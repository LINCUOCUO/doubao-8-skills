#!/usr/bin/env bash
# doubao-8-skills · 一键安装脚本（macOS / Linux / Git Bash）
# 从上游 GitHub 仓库拉取技能文件到本地目录；不修改上游文件，不含任何破解/付费内容。
set -euo pipefail

DEST="./skills"
ALL_IDS="find-skills self-improving skill-creator humanizer-zh doc-skills ppt-master baoyu-skills"

say()  { printf '%s\n' "$*"; }
ok()   { printf '  ✔ %s\n' "$*"; }
warn() { printf '  ⚠ %s\n' "$*"; }

usage() {
  cat <<'EOF'
doubao-8-skills 安装脚本（macOS / Linux / Git Bash）

用法：
  ./install.sh [选项] [技能 ...]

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
  --dest DIR   安装目标目录（默认 ./skills）
  --list       只列出技能 id
  -h, --help   显示本帮助

环境变量：
  BAOYU_PICK   逗号分隔的 baoyu 子技能名，只装这几个，例如：
               BAOYU_PICK=baoyu-cover-image,baoyu-infographic ./install.sh baoyu-skills

④ proactive-agent 不是 SKILL.md 技能，需要 conda + Python 3.10 环境，脚本不代装，
   参见 04-proactive-agent/README.md。
EOF
}

if [ "$#" -eq 0 ]; then usage; exit 0; fi

SKILLS=()
add_skill() { # 去重追加
  case " ${SKILLS[*]:-} " in
    *" $1 "*) ;;
    *) SKILLS+=("$1") ;;
  esac
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dest) DEST="${2:?--dest 需要一个目录参数}"; shift 2 ;;
    --dest=*) DEST="${1#*=}"; shift ;;
    --list) say "$ALL_IDS"; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    all) for i in $ALL_IDS; do add_skill "$i"; done; shift ;;
    find-skills|self-improving|skill-creator|humanizer-zh|doc-skills|ppt-master|baoyu-skills)
      add_skill "$1"; shift ;;
    proactive-agent)
      say "④ proactive-agent 需要 conda 环境（Python 3.10），脚本不代装："
      say "   git clone --depth 1 https://github.com/thunlp/ProactiveAgent.git"
      say "   cd ProactiveAgent"
      say "   conda create -n activeagent python=3.10 && conda activate activeagent && pip install -r requirements.txt"
      exit 0 ;;
    *) say "未知参数：$1（用 --help 看用法）" >&2; exit 2 ;;
  esac
done

command -v git >/dev/null 2>&1 || { say "需要 git，请先安装 Git。"; exit 1; }

TMP="$(mktemp -d)"
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT
mkdir -p "$DEST"

COPY_N=0
CLONED_DIR=""

copy_dir() { # copy_dir <src> <dest-name>
  rm -rf "$DEST/$2"
  cp -R "$1" "$DEST/$2"
  ok "$2 -> $DEST/$2"
  COPY_N=$((COPY_N + 1))
}

clone_once() { # clone_once <cache-name> <url>
  local dir="$TMP/$1"
  if [ ! -d "$dir" ]; then
    printf '⬇ 拉取 %s\n' "$2"
    git clone --depth 1 -q "$2" "$dir"
  fi
  CLONED_DIR="$dir"
}

clone_ppt_master() { # 83MB / 1.3 万个文件，只稀疏拉 skills/ppt-master
  local dir="$TMP/ppt-master"
  if [ ! -d "$dir" ]; then
    printf '⬇ 稀疏拉取 hugohe3/ppt-master（仅 skills/ppt-master）\n'
    git clone --depth 1 -q --filter=blob:none --sparse https://github.com/hugohe3/ppt-master.git "$dir"
    git -C "$dir" sparse-checkout set skills/ppt-master >/dev/null
  fi
  CLONED_DIR="$dir"
}

for s in "${SKILLS[@]}"; do
  case "$s" in
    find-skills)
      clone_once vercel-labs-skills https://github.com/vercel-labs/skills.git
      copy_dir "$CLONED_DIR/skills/find-skills" find-skills ;;
    self-improving)
      clone_once self-improving https://github.com/pskoett/self-improving-agent.git
      copy_dir "$CLONED_DIR/self-improving-agent" self-improving-agent ;;
    skill-creator)
      clone_once anthropics-skills https://github.com/anthropics/skills.git
      copy_dir "$CLONED_DIR/skills/skill-creator" skill-creator ;;
    doc-skills)
      clone_once anthropics-skills https://github.com/anthropics/skills.git
      for d in pdf docx xlsx; do copy_dir "$CLONED_DIR/skills/$d" "$d"; done ;;
    humanizer-zh)
      clone_once humanizer-zh https://github.com/op7418/Humanizer-zh.git
      mkdir -p "$DEST/humanizer-zh"
      cp "$CLONED_DIR/SKILL.md" "$CLONED_DIR/LICENSE" "$CLONED_DIR/README.md" "$CLONED_DIR/CHANGELOG.md" "$DEST/humanizer-zh/"
      ok "humanizer-zh -> $DEST/humanizer-zh"
      COPY_N=$((COPY_N + 1)) ;;
    ppt-master)
      clone_ppt_master
      copy_dir "$CLONED_DIR/skills/ppt-master" ppt-master
      warn "ppt-master 还要装 Python 依赖：cd \"$DEST/ppt-master\" && python3 -m pip install -r requirements.txt" ;;
    baoyu-skills)
      clone_once baoyu-skills https://github.com/JimLiu/baoyu-skills.git
      if [ -n "${BAOYU_PICK:-}" ]; then
        for b in $(printf '%s' "$BAOYU_PICK" | tr ',' ' '); do
          if [ -d "$CLONED_DIR/skills/$b" ]; then
            copy_dir "$CLONED_DIR/skills/$b" "$b"
          else
            warn "找不到 baoyu 子技能：$b"
          fi
        done
      else
        for bdir in "$CLONED_DIR"/skills/*/; do copy_dir "$bdir" "$(basename "$bdir")"; done
        warn "baoyu 全家桶 22 个子技能已全部拷入；建议只留要用的，或用 BAOYU_PICK=baoyu-cover-image ./install.sh baoyu-skills 只装指定的"
      fi ;;
  esac
done

say ""
say "✅ 完成：共 $COPY_N 个技能目录 -> $DEST"
say "   把 $DEST 下的文件夹放到你的 Agent 技能目录，或用 --dest 直接指向技能目录。"
say "   装完建议只留日常最贴的一两个，避免技能互相抢触发。"
