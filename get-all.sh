#!/usr/bin/env bash
# Download the whole app bundle from this private repo as ONE zip. Made for Termux. Root is not needed.
#
#   bash get-all.sh            saves all-apps.zip (about 1.2 GB) in your Download folder
#   bash get-all.sh --unpack   also unpacks it into folders of .apk files (needs about 1.7 GB more)
#
# Optional settings:  OUT_DIR=/some/folder   REF=branch-name   REPO=owner/name
set -euo pipefail

REPO="${REPO:-YOPPY123/Zip-file-apps}"
REF="${REF:-claude/apps}"
UNPACK=0
for a in "$@"; do
  case "$a" in
    --unpack) UNPACK=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "Unknown option: $a (try --help)"; exit 2 ;;
  esac
done

say()  { printf '\n== %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }
die()  { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

# 1. Tools
missing=""
for t in curl unzip gh; do have "$t" || missing="$missing $t"; done
if [ -n "$missing" ]; then
  have pkg || die "Please install:$missing"
  say "Installing:$missing"
  # shellcheck disable=SC2086
  pkg install -y $missing
fi

# 2. Where to save
if [ -z "${OUT_DIR:-}" ]; then
  if [ ! -d "$HOME/storage/downloads" ] && have termux-setup-storage; then
    say "Allow storage access when Android asks"
    termux-setup-storage || true
    for _ in $(seq 1 30); do [ -d "$HOME/storage/downloads" ] && break; sleep 1; done
  fi
  if [ -d "$HOME/storage/downloads" ]; then OUT_DIR="$HOME/storage/downloads"; else OUT_DIR="$HOME"; fi
fi
mkdir -p "$OUT_DIR"
OUT="$OUT_DIR/all-apps.zip"
PART="$OUT.part"

need_mb=1300; [ "$UNPACK" = 1 ] && need_mb=3000
free_mb=$(df -Pk "$OUT_DIR" 2>/dev/null | awk 'NR==2 {print int($4/1024)}')
if [ -n "${free_mb:-}" ] && [ "$free_mb" -lt "$need_mb" ]; then
  die "Not enough free space in $OUT_DIR: $free_mb MB free, about $need_mb MB needed."
fi

# 3. Sign in (the repo is private)
TOKEN="${GH_TOKEN:-${GITHUB_TOKEN:-}}"
if [ -z "$TOKEN" ]; then
  if ! gh auth status -h github.com >/dev/null 2>&1; then
    say "Sign in to GitHub as the owner of the repo"
    gh auth login -h github.com -p https -w
  fi
  TOKEN="$(gh auth token -h github.com)"
fi

# 4. Download: GitHub builds one zip of the whole branch
fetch() {
  curl -L --retry 3 --retry-delay 5 -# \
    -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" \
    -o "$PART" -w '%{http_code}' "$1"
}
say "Downloading everything as one zip (about 1.2 GB) to $OUT"
code=$(fetch "https://api.github.com/repos/$REPO/zipball/$REF" || true)
if [ "$code" = "404" ]; then
  say "Branch '$REF' not found, trying the repo's default branch"
  code=$(fetch "https://api.github.com/repos/$REPO/zipball" || true)
fi
if [ "$code" != "200" ]; then
  rm -f "$PART"
  die "Download failed (HTTP $code). Check your connection and that 'gh auth status' shows an account that can open $REPO."
fi

# 5. Check the download
say "Checking the zip"
unzip -tq "$PART" >/dev/null || { rm -f "$PART"; die "The zip is damaged. Run the script again."; }
mv -f "$PART" "$OUT"

names=$(unzip -Z1 "$OUT")
sums=$(printf '%s\n' "$names" | grep '/SHA256SUMS.txt$' | head -n 1 || true)
inner=$(printf '%s\n' "$names" | grep '\.zip$' || true)
count=$(printf '%s\n' "$inner" | grep -c . || true)
if [ -n "$sums" ] && have sha256sum; then
  bad=0
  while read -r want file; do
    [ -n "$file" ] || continue
    path=$(printf '%s\n' "$inner" | grep "/$file\$" | head -n 1 || true)
    [ -n "$path" ] || { echo "  missing: $file"; bad=1; continue; }
    got=$(unzip -p "$OUT" "$path" | sha256sum | cut -d' ' -f1)
    [ "$got" = "$want" ] || { echo "  checksum mismatch: $file"; bad=1; }
  done <<EOF
$(unzip -p "$OUT" "$sums")
EOF
  [ "$bad" = 0 ] || die "Some files inside the zip did not match their checksums. Run the script again."
  echo "All $count category zips inside match their checksums."
fi

# 6. Optional: unpack into folders of .apk files
if [ "$UNPACK" = 1 ]; then
  DEST="$OUT_DIR/all-apps"
  say "Unpacking into $DEST"
  mkdir -p "$DEST"
  tmp="$DEST/.inner.zip"
  printf '%s\n' "$inner" | while read -r path; do
    [ -n "$path" ] || continue
    unzip -p "$OUT" "$path" > "$tmp"
    unzip -qo "$tmp" -d "$DEST"
    rm -f "$tmp"
    echo "  $(basename "$path" .zip)"
  done
  for f in README.md apps.csv; do
    p=$(printf '%s\n' "$names" | grep "/$f\$" | head -n 1 || true)
    [ -n "$p" ] && unzip -p "$OUT" "$p" > "$DEST/$f"
  done
  apks=$(find "$DEST" -name '*.apk' | wc -l | tr -d ' ')
  echo "Unpacked $apks apps into $DEST"
fi

say "Done"
echo "One zip with everything: $OUT ($(du -h "$OUT" | cut -f1))"
[ "$UNPACK" = 1 ] || echo "It holds $count category zips. Run again with --unpack to turn them into folders of .apk files."
