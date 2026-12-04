#!/usr/bin/env bash
# 课程资料离线包 · 读者一键落位脚本（macOS / Linux）
#
# 用法：
#   bash tools/setup-assets.sh --zip ~/Downloads/cs329-assets-20261204.zip
#   bash tools/setup-assets.sh --url https://github.com/.../cs329-assets.zip
#   bash tools/setup-assets.sh --zip ... --force     # 覆盖已有文件
set -euo pipefail

ZIP=""; URL=""; FORCE=0
DEST="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

while [ $# -gt 0 ]; do
  case "$1" in
    --zip) ZIP="$2"; shift 2 ;;
    --url) URL="$2"; shift 2 ;;
    --dest) DEST="$2"; shift 2 ;;
    --force|-f) FORCE=1; shift ;;
    *) echo "未知参数：$1"; exit 1 ;;
  esac
done

if [ -z "$ZIP" ]; then
  if [ -z "$URL" ]; then echo "需要 --zip <本地包> 或 --url <下载地址>"; exit 1; fi
  mkdir -p "$DEST/_assets/download"
  ZIP="$DEST/_assets/download/$(basename "$URL")"
  echo "下载 $URL ..."
  curl -L --fail -o "$ZIP" "$URL"
fi

TMP="$(mktemp -d)"
python3 - "$ZIP" "$TMP" <<'PY'
import os, sys, zipfile
z, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(z) as f:
    f.extractall(out)
PY

ROOT="$TMP"
[ -d "$TMP/cs329-assets" ] && ROOT="$TMP/cs329-assets"

copied=0; skipped=0
while IFS= read -r -d '' src; do
  rel="${src#$ROOT/}"
  [ "$(basename "$src")" = "README.md" ] && [ "$rel" = "README.md" ] && continue
  case "$rel" in
    pdf/*) dst="$DEST/_assets/$rel" ;;
    *)     dst="$DEST/$rel" ;;
  esac
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then skipped=$((skipped+1)); continue; fi
  cp -f "$src" "$dst"; copied=$((copied+1))
done < <(find "$ROOT" -type f -print0)

rm -rf "$TMP"
echo
echo "== 完成 =="
echo "落位 $copied 个文件，跳过 $skipped 个（已存在；--force 可覆盖）"
echo "现在可以打开 docs/course/<讲>/page_index.md 看带图版本。"
