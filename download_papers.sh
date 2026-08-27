#!/usr/bin/env bash
#
# 一键重建完整文献库：从 arXiv 官方下载 papers.json 中的全部 PDF。
#
#   ./download_papers.sh              # 默认 4 并发，下载到脚本所在目录
#   ./download_papers.sh -j 8         # 8 并发（更快，但请勿超过 8）
#   ./download_papers.sh -o ~/papers  # 指定输出目录
#   ./download_papers.sh --verify     # 只校验已有文件，不下载
#
# 特性：断点续传（已存在的自动跳过）、失败重试 3 次、PDF 完整性校验。
# 重复运行是安全的，只会补齐缺失项。
#
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$SCRIPT_DIR"
JOBS=4
VERIFY_ONLY=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    -j|--jobs)   JOBS="${2:-4}"; shift 2 ;;
    -o|--output) OUT="${2:-$SCRIPT_DIR}"; shift 2 ;;
    --verify)    VERIFY_ONLY=1; shift ;;
    -h|--help)   sed -n '3,14p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)           echo "未知参数: $1（用 -h 查看用法）" >&2; exit 2 ;;
  esac
done

# ---- 依赖检查 ----
missing=""
for cmd in python3 curl; do
  command -v "$cmd" >/dev/null 2>&1 || missing="$missing $cmd"
done
if [[ -n "$missing" ]]; then
  echo "错误: 缺少依赖:$missing" >&2
  echo "  macOS : brew install python3 curl" >&2
  echo "  Ubuntu: sudo apt install -y python3 curl" >&2
  echo "  Windows: 请在 Git Bash 或 WSL 中运行" >&2
  exit 1
fi

JSON="$SCRIPT_DIR/papers.json"
if [[ ! -f "$JSON" ]]; then
  echo "错误: 找不到 $JSON" >&2
  echo "请确认你在仓库根目录下运行本脚本。" >&2
  exit 1
fi

TOTAL=$(python3 -c "import json;print(len(json.load(open('$JSON'))))") || {
  echo "错误: papers.json 解析失败" >&2; exit 1; }

# ---- 生成任务清单 ----
TASKS="$(mktemp)"
trap 'rm -f "$TASKS"' EXIT
python3 -c "
import json
for p in json.load(open('$JSON')):
    print('\t'.join([p['category'], p['arxiv_id'], p['filename']]))
" > "$TASKS"

# ---- 校验函数：>10KB 且以 %PDF 开头 ----
is_valid_pdf() {
  [[ -f "$1" ]] || return 1
  local sz; sz=$(wc -c < "$1" 2>/dev/null || echo 0)
  [[ "$sz" -gt 10240 ]] || return 1
  head -c 4 "$1" 2>/dev/null | grep -q '%PDF'
}

# ---- --verify 模式 ----
if [[ "$VERIFY_ONLY" -eq 1 ]]; then
  good=0; bad=0
  while IFS=$'\t' read -r cat id fname; do
    if is_valid_pdf "$OUT/$cat/$fname"; then good=$((good+1))
    else bad=$((bad+1)); echo "缺失/损坏: $id  $cat/$fname"; fi
  done < "$TASKS"
  echo "----------------------------------------"
  echo "校验结果: 完好 $good / $TOTAL   缺失或损坏 $bad"
  [[ "$bad" -eq 0 ]] && echo "文献库完整。" || echo "运行 ./download_papers.sh 补齐。"
  exit 0
fi

echo "========================================"
echo " 图像隐真与示假 文献库下载"
echo " 论文数: $TOTAL   并发: $JOBS"
echo " 输出至: $OUT"
echo "========================================"

# 预建目录，避免并发 mkdir 竞争
cut -f1 "$TASKS" | sort -u | while read -r cat; do mkdir -p "$OUT/$cat"; done

# ---- 并发执行 ----
# worker 逻辑内联传给 bash -c，不依赖 export -f（macOS bash 3.2 不可靠）
WORKER='
set -uo pipefail
cat="$1"; id="$2"; fname="$3"
out="$OUT/$cat/$fname"
valid() {
  [ -f "$1" ] || return 1
  sz=$(wc -c < "$1" 2>/dev/null || echo 0)
  [ "$sz" -gt 10240 ] || return 1
  head -c 4 "$1" 2>/dev/null | grep -q "%PDF"
}
if valid "$out"; then echo "SKIP $id"; exit 0; fi
rm -f "$out"
for attempt in 1 2 3; do
  curl -sL --max-time 300 -A "arxiv-lit-collector/1.0 (academic use)" \
       -o "$out" "https://arxiv.org/pdf/$id" 2>/dev/null
  if valid "$out"; then
    echo "OK   $id $(( $(wc -c < "$out") / 1024 ))KB"
    sleep 1; exit 0
  fi
  rm -f "$out"
  sleep $(( attempt * 5 ))
done
echo "FAIL $id"
exit 0
'

LOG="$(mktemp)"
trap 'rm -f "$TASKS" "$LOG"' EXIT

# 后台进度显示（仅在交互终端；重定向到文件时改为每 20 篇打一行，避免刷屏）
if [ -t 1 ]; then
  ( while [ -f "$LOG" ]; do
      n=$(wc -l < "$LOG" 2>/dev/null | tr -d " ")
      printf "\r进度: %s/%s  " "${n:-0}" "$TOTAL"
      sleep 2
    done ) 2>/dev/null &
else
  ( last=0
    while [ -f "$LOG" ]; do
      n=$(wc -l < "$LOG" 2>/dev/null | tr -d " "); n=${n:-0}
      if [ "$n" -ge $((last + 20)) ]; then
        echo "进度: $n/$TOTAL"; last=$n
      fi
      sleep 5
    done ) 2>/dev/null &
fi
PROGRESS_PID=$!

tr '\t' '\n' < "$TASKS" \
  | OUT="$OUT" xargs -P "$JOBS" -n 3 bash -c "$WORKER" _ \
  >> "$LOG" 2>/dev/null

kill "$PROGRESS_PID" 2>/dev/null || true
wait "$PROGRESS_PID" 2>/dev/null || true
[ -t 1 ] && printf "\r%*s\r" 40 "" || true

ok=$(grep -c '^OK'   "$LOG" 2>/dev/null | tr -d ' \n' || true); ok=${ok:-0}
skip=$(grep -c '^SKIP' "$LOG" 2>/dev/null | tr -d ' \n' || true); skip=${skip:-0}
fail=$(grep -c '^FAIL' "$LOG" 2>/dev/null | tr -d ' \n' || true); fail=${fail:-0}
grep '^FAIL' "$LOG" 2>/dev/null | sed 's/^FAIL /  失败: /'
rm -f "$LOG"

echo "========================================"
echo " 新下载 $ok   已存在 $skip   失败 $fail"

# ---- 最终校验 ----
good=0
while IFS=$'\t' read -r cat id fname; do
  is_valid_pdf "$OUT/$cat/$fname" && good=$((good+1))
done < "$TASKS"
echo " 文献库完整度: $good / $TOTAL"
echo "========================================"

if [[ "$good" -eq "$TOTAL" ]]; then
  echo "全部就绪，内容与原仓库一致。"
  exit 0
else
  echo "尚缺 $((TOTAL - good)) 篇。重新运行本脚本可续传（arXiv 偶发限流属正常）。"
  exit 1
fi
