#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${1:-}" in
  "") options=() ;;
  --independent) options=(--paranoid) ;;
  *) echo "Usage: $0 [--independent]" >&2; exit 2 ;;
esac
[[ $# -le 1 ]] || exit 2
repo=$PWD
mkdir -p .lake/release-verification
logs=$(mktemp -d .lake/release-verification/run.XXXXXX)
logs=$(cd "$logs" && pwd -P)
trap 'status=$?; printf "overall\t%s\n" "$status" >> "$logs/status.tsv"' EXIT
run() {
  local name=$1 status=0
  shift
  printf '%q ' "$@" > "$logs/$name.command"
  printf '\n' >> "$logs/$name.command"
  "$@" > "$logs/$name.log" 2>&1 || status=$?
  printf '%s\t%s\n' "$name" "$status" | tee -a "$logs/status.tsv"
  tail -n 10 "$logs/$name.log"
  return "$status"
}
echo "Verification evidence: $logs"
check_environment() {
  [[ $(uname -s) == Linux ]] || { echo 'Linux is required.' >&2; return 2; }
  python3 -c 'import sys; print(sys.version); sys.exit(0 if sys.version_info >= (3,11) else 2)'
}
check_toolchain() {
  cat lean-toolchain
  lean --version
  [[ $(cat lean-toolchain) == leanprover/lean4:v4.35.0 ]] || return 2
  [[ $(lean --version) == *"commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,"* ]] || return 2
}
prepare() {
  python3 - "$repo" "$logs/project" <<'PY'
from pathlib import Path
import shutil
import sys

root, stage = map(Path, sys.argv[1:])
stage.mkdir()
for line in (root / 'verification/files.sha256').read_text().splitlines():
    name = line.split('  ', 1)[1]
    dst = stage / name
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(root / name, dst)
shutil.copy2(root / 'verification/files.sha256', stage / 'verification/files.sha256')
with (stage / 'lakefile.toml').open('a') as target:
    target.write('\n' + (stage / 'comparators/lakefile.fragment.toml').read_text())
PY
}
run environment check_environment
run source-snapshot python3 verification/check.py
run source-record cp verification/source.json "$logs/source.json"
run toolchain check_toolchain
run sandbox-availability command -v bwrap
unset COMPARATOR_BWRAP
run sandbox bwrap --unshare-all --ro-bind / / --dev /dev --proc /proc -- /bin/true
run stage prepare
cd "$logs/project"
run resolve-dependencies lake env lean --version
run public-cache lake exe cache get
run core-comparator timeout --kill-after=30s "${COMPARATOR_TIMEOUT:-90m}" lake comparator --config comparators/core.json "${options[@]}"
run extended-comparator timeout --kill-after=30s "${COMPARATOR_TIMEOUT:-90m}" lake comparator --config comparators/extended.json "${options[@]}"
run production-build lake --no-cache --no-ansi build KM
run statement-and-axiom-check lake env lean verification/Check.lean
cd "$repo"
run axiom-policy python3 verification/check.py --axiom-log "$logs/statement-and-axiom-check.log"
