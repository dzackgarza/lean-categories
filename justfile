
set dotenv-load := true

ai_review_ci := env_var("HOME") / "ai-review-ci"

[private]
default:
    @just --list

[private]
update:
    @LEAN_ADMISSION_BUDGET="${LEAN_UPDATE_BUDGET:-300s}" scripts/lean-admission.sh env MATHLIB_NO_CACHE_ON_UPDATE=1 lake update


[private]
build:
    @just cache
    @scripts/build-timing.sh

[private]
cache:
    @if [ -f /opt/lean-image.json ]; then exec python3 scripts/check-shared-image.py; fi; exec scripts/cache-get.sh

[private]
loop +MODULES:
    #!/usr/bin/env bash
    set -euo pipefail
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    export BUILD_TIMING_INPUT="{{MODULES}}"
    export LEAN_ADMISSION_BUDGET="${LEAN_LOOP_BUDGET:-300s}"
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
        set -euo pipefail
        for source_path in "$@"; do
            case "$source_path" in
                /*|*..*) echo "loop: expected a repository-relative Lean source path" >&2; exit 2 ;;
                *.lean) ;;
                *) echo "loop: expected one or more .lean source paths" >&2; exit 2 ;;
            esac
            if [[ "$source_path" != LeanCategories/* && -f "LeanCategories/$source_path" ]]; then
                source_path="LeanCategories/$source_path"
            fi
            module="${source_path%.lean}"
            module="${module//\//.}"
            echo "loop: $module dependencies"
            lake build --no-ansi "+$module:deps"
            echo "loop: $source_path elaboration"
            lake env lean "$source_path"
        done
    ' _ {{MODULES}}

[doc("Elaborate one small Lean file, rejecting missing, empty or multiple selectors.")]
test-file FILE:
    #!/usr/bin/env bash
    set -euo pipefail
    source_path="{{FILE}}"
    case "$source_path" in
        /*|*..*) echo "test-file: expected a repository-relative Lean source path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-file: expected one .lean source path" >&2; exit 2 ;;
    esac
    [ -f "$source_path" ] || { echo "test-file: no such Lean file: $source_path" >&2; exit 2; }
    [ -s "$source_path" ] || { echo "test-file: an empty source file selects no elaboration case" >&2; exit 2; }
    module="${source_path%.lean}"
    module="${module//\//.}"
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    echo "test-file: $module (LEAN_TEST_TIMEOUT=${LEAN_TEST_TIMEOUT:-60s})"
    export LEAN_ADMISSION_BUDGET="${LEAN_TEST_TIMEOUT:-60s}"
    scripts/lean-admission.sh scripts/build-timing.sh "+$module"

[doc("Run the complete repository quality gate")]
[private]
test:
    #!/usr/bin/env bash
    set -euo pipefail
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    export LEAN_ADMISSION_BUDGET="${LEAN_GATE_BUDGET:-1h}"
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
        set -euo pipefail
        scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_lean_admission.py
        scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_foundational_frontier.py
        scripts/build-timing.sh --log just cache
        scripts/build-timing.sh
        scripts/build-timing.sh --log just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . lean-no-sorry
        just _lean-vacuity-audit
        just _lean-mathlib-lint-audit
        just _lean-unused-variables
        just _lean-axiom-audit
    '

[private]
test-commit:
    @just -f {{ai_review_ci}}/justfiles/lean.just -d . test-commit

[private]
test-prepare TARGET:
    #!/usr/bin/env bash
    set -euo pipefail
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    source_path="{{TARGET}}"
    case "$source_path" in
        /*|*..*) echo "test-prepare: expected a repository-relative Lean source path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-prepare: expected one .lean source path" >&2; exit 2 ;;
    esac
    [ -f "$source_path" ] || { echo "test-prepare: no such Lean file: $source_path" >&2; exit 2; }
    module="${source_path%.lean}"
    module="${module//\//.}"
    export LEAN_ADMISSION_BUDGET="${LEAN_PREPARATION_BUDGET:-300s}"
    export module
    scripts/lean-admission.sh bash -c '
        set +e
        lake build --no-build "+$module:deps"
        status=$?
        set -e
        if [ "$status" -ne 0 ] && [ "$status" -ne 3 ]; then exit "$status"; fi
        just cache && scripts/build-timing.sh "+$module:deps"
    '

[private]
test-ci: test-image-lock test

[private]
test-image-lock:
    @scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_research_image_lock.py

[private]
reference-graph:
    @lake env lean scripts/reference_graph.lean

[private]
publish-prove2me *ARGS:
    @python3 scripts/publish_prove2me.py {{ARGS}}

[private]
foundational-frontier:
    @python3 scripts/foundational_frontier.py > FOUNDATIONAL_FRONTIER.md

[private]
_lean-axiom-audit:
    @scripts/build-timing.sh --log lake exe lean-categories-axiom-audit

[private]
_lean-vacuity-audit:
    @scripts/build-timing.sh LeanCategories.Tools.VacuityAudit

[private]
_lean-mathlib-lint-audit:
    @scripts/build-timing.sh LeanCategories.Tools.MathlibLintAudit

[private]
_lean-unused-variables:
    #!/usr/bin/env bash
    set -euo pipefail
    matches="$(scripts/build-timing.sh 2>&1 | grep -B2 'linter.unusedVariables' || true)"
    if [ -n "$matches" ]; then
        echo "$matches"
        echo 'ERROR: unused-variable/parameter warnings present (Lean core linter.unusedVariables).' >&2
        exit 1
    fi

[private]
test-push:
    @just -f {{ai_review_ci}}/justfiles/lean.just -d . test-push

[private]
site-build:
    @python3 site/build.py

[private]
site-preview: site-build
    @uvx --from quarto-cli quarto preview site --port 7655

[private]
site-render: site-build
    @uvx --from quarto-cli quarto render site --output-dir _site

[doc("Install or refresh the OpenMath OS worker tools.")]
[private]
setup-openmath-os:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ ! -e "$HOME/ai/.git" ]]; then
        git clone --depth 1 --single-branch --branch main https://github.com/dzackgarza/ai.git "$HOME/ai"
    else
        git -C "$HOME/ai" pull --ff-only
    fi
    REPO="$HOME/ai" just -f "$HOME/ai/justfile" setup-openmath-os

[private]
_ci-worker-lean:
    curl -sSfL https://elan.lean-lang.org/elan-init.sh | sh -s -- -y --default-toolchain none
    echo "$HOME/.elan/bin" >> "$GITHUB_PATH"
    "$HOME/.elan/bin/lake" exe cache get
