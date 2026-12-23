<#
doubao-8-skills · 一键安装脚本（Windows PowerShell 5.1+ / PowerShell 7）

用法：
  .\install.ps1 -List
  .\install.ps1 find-skills, skill-creator, humanizer-zh, doc-skills
  .\install.ps1 -All
  .\install.ps1 -Dest "$HOME\.claude\skills" skill-creator

环境变量：
  $env:BAOYU_PICK = "baoyu-cover-image,baoyu-infographic"
  .\install.ps1 baoyu-skills
#>
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Skills = @(),
    [string]$Dest = ".\skills",
    [switch]$All,
    [switch]$List,
    [switch]$Help
)

$ErrorActionPreference = "Stop"

$AllIds = @("find-skills", "self-improving", "skill-creator", "humanizer-zh", "doc-skills", "ppt-master", "baoyu-skills")

function Show-Usage {
@"
doubao-8-skills 安装脚本（Windows PowerShell）

用法：
  .\install.ps1 [技能 ...] [-Dest 目录] [-All] [-List]

技能 id：
  find-skills     ① 找技能（vercel-labs/skills，MIT）
  self-improving  ② AI 错题本（pskoett/self-improving-agent，无 LICENSE）
  skill-creator   ③ 造技能（anthropics/skills，Apache-2.0）
  humanizer-zh    ⑥ 去 AI 味（op7418/Humanizer-zh，MIT）
  doc-skills      ⑧ pdf + docx + xlsx（anthropics/skills，Apache-2.0）
  ppt-master      ⑦ 原生 PPTX（hugohe3/ppt-master，MIT，需 Python 3.10–3.14）
  baoyu-skills    ⑤ 内容创作全家桶 22 个子技能（JimLiu/baoyu-skills，MIT）
  all             以上 7 个可脚本安装的全部（不含 ④ proactive-agent）

选项：
  -Dest DIR   安装目标目录（默认 .\skills）
  -List       只列出技能 id
  -All        同上 all
  -Help       显示本帮助

环境变量：
  BAOYU_PICK  逗号分隔的 baoyu 子技能名，只装这几个，例如：
              `$env:BAOYU_PICK = "baoyu-cover-image"; .\install.ps1 baoyu-skills

④ proactive-agent 不是 SKILL.md 技能，需要 conda + Python 3.10 环境，脚本不代装，
   参见 04-proactive-agent\README.md。
"@
}

if ($Help) { Show-Usage; exit 0 }
if ($List) { $AllIds | ForEach-Object { Write-Output $_ }; exit 0 }

if ($All) { $Skills += $AllIds }
if (-not $Skills -or $Skills.Count -eq 0) { Show-Usage; exit 0 }

# 展开 all / 去重
$expanded = New-Object System.Collections.Generic.List[string]
foreach ($s in $Skills) {
    $ids = if ($s -eq "all") { $AllIds } else { @($s) }
    foreach ($id in $ids) {
        if (-not $expanded.Contains($id)) { $expanded.Add($id) }
    }
}

if ($expanded -contains "proactive-agent") {
    Write-Output "④ proactive-agent 需要 conda 环境（Python 3.10），脚本不代装："
    Write-Output "   git clone --depth 1 https://github.com/thunlp/ProactiveAgent.git"
    Write-Output "   cd ProactiveAgent"
    Write-Output "   conda create -n activeagent python=3.10; conda activate activeagent; pip install -r requirements.txt"
    exit 0
}

$known = $AllIds + @("proactive-agent")
foreach ($id in $expanded) {
    if ($known -notcontains $id) { Write-Output "未知参数：$id（用 -Help 看用法）"; exit 2 }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Output "需要 git，请先安装 Git。"; exit 1 }

$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("doubao-8-skills-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $Tmp -Force | Out-Null
New-Item -ItemType Directory -Path $Dest -Force | Out-Null

$script:ClonedDir = ""
$script:CopyN = 0

function Clone-Once([string]$Name, [string]$Url) {
    $dir = Join-Path $Tmp $Name
    if (-not (Test-Path $dir)) {
        Write-Output "拉取 $Url"
        git clone --depth 1 -q $Url $dir
        if ($LASTEXITCODE -ne 0) { throw "git clone 失败：$Url" }
    }
    $script:ClonedDir = $dir
}

function Copy-SkillDir([string]$Src, [string]$Name) {
    $target = Join-Path $Dest $Name
    if (Test-Path $target) { Remove-Item -Recurse -Force $target }
    Copy-Item -Recurse -Force $Src $target
    Write-Output "  OK $Name -> $target"
    $script:CopyN++
}

try {
    foreach ($s in $expanded) {
        switch ($s) {
            "find-skills" {
                Clone-Once "vercel-labs-skills" "https://github.com/vercel-labs/skills.git"
                Copy-SkillDir (Join-Path $script:ClonedDir "skills\find-skills") "find-skills"
            }
            "self-improving" {
                Clone-Once "self-improving" "https://github.com/pskoett/self-improving-agent.git"
                Copy-SkillDir (Join-Path $script:ClonedDir "self-improving-agent") "self-improving-agent"
            }
            "skill-creator" {
                Clone-Once "anthropics-skills" "https://github.com/anthropics/skills.git"
                Copy-SkillDir (Join-Path $script:ClonedDir "skills\skill-creator") "skill-creator"
            }
            "doc-skills" {
                Clone-Once "anthropics-skills" "https://github.com/anthropics/skills.git"
                foreach ($d in @("pdf", "docx", "xlsx")) {
                    Copy-SkillDir (Join-Path $script:ClonedDir "skills\$d") $d
                }
            }
            "humanizer-zh" {
                Clone-Once "humanizer-zh" "https://github.com/op7418/Humanizer-zh.git"
                $target = Join-Path $Dest "humanizer-zh"
                New-Item -ItemType Directory -Path $target -Force | Out-Null
                foreach ($f in @("SKILL.md", "LICENSE", "README.md", "CHANGELOG.md")) {
                    Copy-Item -Force (Join-Path $script:ClonedDir $f) (Join-Path $target $f)
                }
                Write-Output "  OK humanizer-zh -> $target"
                $script:CopyN++
            }
            "ppt-master" {
                $dir = Join-Path $Tmp "ppt-master"
                if (-not (Test-Path $dir)) {
                    Write-Output "稀疏拉取 hugohe3/ppt-master（仅 skills/ppt-master）"
                    git clone --depth 1 -q --filter=blob:none --sparse https://github.com/hugohe3/ppt-master.git $dir
                    if ($LASTEXITCODE -ne 0) { throw "git clone 失败：ppt-master" }
                    git -C $dir sparse-checkout set skills/ppt-master | Out-Null
                }
                $script:ClonedDir = $dir
                Copy-SkillDir (Join-Path $script:ClonedDir "skills\ppt-master") "ppt-master"
                Write-Output "  ⚠ ppt-master 还要装 Python 依赖：cd `"$Dest\ppt-master`"; python -m pip install -r requirements.txt"
            }
            "baoyu-skills" {
                Clone-Once "baoyu-skills" "https://github.com/JimLiu/baoyu-skills.git"
                $pick = $env:BAOYU_PICK
                if ($pick) {
                    foreach ($b in ($pick -split ",")) {
                        $b = $b.Trim()
                        if (-not $b) { continue }
                        $src = Join-Path $script:ClonedDir "skills\$b"
                        if (Test-Path $src) { Copy-SkillDir $src $b }
                        else { Write-Output "  ⚠ 找不到 baoyu 子技能：$b" }
                    }
                } else {
                    foreach ($d in (Get-ChildItem (Join-Path $script:ClonedDir "skills") -Directory)) {
                        Copy-SkillDir $d.FullName $d.Name
                    }
                    Write-Output "  ⚠ baoyu 全家桶 22 个子技能已全部拷入；建议只留要用的，或设置 BAOYU_PICK 只装指定的"
                }
            }
        }
    }
    Write-Output ""
    Write-Output "✅ 完成：共 $script:CopyN 个技能目录 -> $Dest"
    Write-Output "   把 $Dest 下的文件夹放到你的 Agent 技能目录，或用 -Dest 直接指向技能目录。"
    Write-Output "   装完建议只留日常最贴的一两个，避免技能互相抢触发。"
}
finally {
    if (Test-Path $Tmp) { Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue }
}