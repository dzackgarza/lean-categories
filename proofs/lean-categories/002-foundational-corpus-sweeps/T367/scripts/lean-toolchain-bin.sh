#!/usr/bin/env bash
# Print the `bin` directory of the Lean toolchain this repository pins in
# `lean-toolchain`, so a recipe runs the pinned compiler and never whatever
# `lake` the host happens to have on `PATH` (lean-categories#245).
#
# Elan keeps an installed toolchain at `$ELAN_HOME/toolchains/<name>/bin`, where
# `<name>` is the toolchain's reference with `/` written `--` and `:` written
# `---`: `leanprover/lean4:v4.37.0-rc1` is `leanprover--lean4---v4.37.0-rc1`.
# `$ELAN_HOME/bin` holds Elan's shims, and a host that installed only the
# toolchain has no such directory -- which is how a focused recipe came to run
# `/opt/lean`'s 4.33.1 `lake` in front of a v4.37.0-rc1 repository: the `PATH`
# prepend supplied nothing and the ambient compiler won.
#
# Order of lookup (lean-categories#263):
#
#   1. `$ELAN_HOME`, if it is set to another directory than `$HOME/.elan`; then
#      nothing else is tried. The recipes of the justfile set `ELAN_HOME` to
#      `$HOME/.elan` when it is unset, so that value means "not chosen".
#   2. `$HOME/.elan`, if it holds the toolchain.
#   3. `/opt/elan`, the Elan home of the research image, if it holds the toolchain.
#      `LEAN_IMAGE_ELAN_HOME` names another place for the test of this script.
#   4. On a host without `$HOME/.elan`: the directory of the `lean` and `lake` on
#      `PATH`, launchers into the running research container, if `lean --version`
#      prints the pinned version. A host with `$HOME/.elan` has Elan's shims on
#      `PATH`, and a shim installs a missing toolchain when it is called.
#
# A missing installation is this script's failure. It names the directory it
# expected and the command that installs it. Falling back to another Lean is
# never an option here: the missing dependency *is* the compiler that the
# sources, the oleans and the build store's traces are built against, and a
# build against a different one fails inside the dependencies instead of at the
# thing that is actually absent.
set -euo pipefail
cd "$(dirname "$0")/.."

pin="$(tr -d '\n' < lean-toolchain)"
[ -n "$pin" ] || { echo "lean-toolchain-bin: lean-toolchain is empty" >&2; exit 1; }
ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
image_elan_home="${LEAN_IMAGE_ELAN_HOME:-/opt/elan}"
name="${pin//:/---}"
name="${name//\//--}"
bin="$ELAN_HOME/toolchains/$name/bin"

holds_toolchain() { [ -x "$1/toolchains/$name/bin/lake" ] && [ -x "$1/toolchains/$name/bin/lean" ]; }

# The directory of `lean` and `lake` on `PATH`, if that `lean` reports the pinned version.
pinned_launcher() {
  local launcher version
  launcher="$(command -v lean)" || return 1
  launcher="$(dirname "$launcher")"
  [ -x "$launcher/lake" ] || return 1
  version="$("$launcher/lean" --version 2>/dev/null)" || return 1
  [[ "$version" == "Lean (version ${pin##*:v},"* ]] || return 1
  printf '%s\n' "$launcher"
}

if [ "$ELAN_HOME" = "$HOME/.elan" ] && ! holds_toolchain "$ELAN_HOME"; then
  if holds_toolchain "$image_elan_home"; then
    printf '%s\n' "$image_elan_home/toolchains/$name/bin"
    exit 0
  fi
  if [ ! -e "$ELAN_HOME" ] && launcher_bin="$(pinned_launcher)"; then
    printf '%s\n' "$launcher_bin"
    exit 0
  fi
fi

if [ ! -d "$ELAN_HOME/toolchains/$name" ]; then
  missing="$ELAN_HOME/toolchains/$name (the whole toolchain)"
elif [ ! -x "$bin/lake" ] || [ ! -x "$bin/lean" ]; then
  missing="$bin/lake or $bin/lean"
else
  missing=""
fi

if [ -n "$missing" ]; then
  cat >&2 <<EOF
lean-toolchain-bin: the toolchain this repository pins is not installed.

  lean-toolchain:        $pin
  expected installation: $bin
  missing:               $missing
  install it with:       elan toolchain install $pin
  ELAN_HOME:             $ELAN_HOME

This recipe does not fall back to another Lean: the sources, the oleans and the
build store's traces are built against this exact toolchain.
EOF
  exit 1
fi

printf '%s\n' "$bin"
