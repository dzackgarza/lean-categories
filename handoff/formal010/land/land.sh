#!/bin/bash
# land.sh TASK COMMIT: bring one prepared commit through run fce05f2c.
# STAGE=prep  bind, apply, tick the box, write commit-paths.txt and commit-message.txt, build and audit.
# STAGE=adv   advance the run, which runs the commit check, commits and pushes.
set -euo pipefail
T=$1 C=$2 R=fce05f2c
HERE=$(cd "$(dirname "$0")" && pwd)
export PATH="$HOME/.elan/toolchains/leanprover--lean4---v4.38.0-rc2/bin:$HOME/.local/bin:$PATH"
unset UV_NATIVE_TLS
cd /home/claude/lc-land
F=specs/010-public-api-functorial-transport/tasks.md
D=.specify/workflows/runs/$R
case ${STAGE:?set STAGE to prep or adv} in
prep)
  mkdir -p "$HOME/lc-timings"
  git ls-files -o --exclude-standard build-timings | xargs -r -I{} mv {} "$HOME/lc-timings/"
  [ -z "$(git status --short)" ] || { git status --short; echo 'The checkout has other changes.' >&2; exit 1; }
  speckit-flow bind $R --feature specs/010-public-api-functorial-transport
  python3 -c 'import json,sys; b=json.load(open(sys.argv[1])); sys.exit(b["tasks"] != [sys.argv[2]])' "$D/binding.json" "$T"
  git diff --binary "$C~1" "$C" -- . ":!$F" | git apply --index --whitespace=nowarn
  sed -i "s/^- \[ \] $T /- [x] $T /" "$F"
  git add "$F"
  git diff --cached --no-renames --name-only | grep -vx "$F" > "$D/commit-paths.txt"
  cp "$HERE/msg/$T" "$D/commit-message.txt"
  LEAN_BATCH_BUDGET=${BUDGET:-560s} just _lean-mathlib-lint-audit </dev/null
  ;;
adv)
  O=$(speckit-flow next $R | python3 -c 'import json,sys; print(json.load(sys.stdin)["occurrence_id"])')
  speckit-flow advance $R "$O" task_done
  ;;
esac
