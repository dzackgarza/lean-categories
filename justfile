
set dotenv-load := true
set positional-arguments := true

ai_review_ci := env_var("HOME") / "ai-review-ci"

[private]
default:
    @just --list

[doc("Validate selector content and the category-version projection")]
test-projection:
    @python3 -m unittest discover -s tests -p test_selector_content.py

[private]
update:
    @LEAN_ADMISSION_BUDGET="${LEAN_UPDATE_BUDGET:-300s}" scripts/lean-admission.sh env MATHLIB_NO_CACHE_ON_UPDATE=1 lake update


[private]
build:
    @just cache
    @LEAN_BATCH_BUDGET="${LEAN_BUILD_BUDGET:-600s}" scripts/build-timing.sh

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
    export BUILD_TIMING_INPUT="$*"
    export LEAN_ADMISSION_BUDGET="${LEAN_LOOP_BUDGET:-300s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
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
            lake lean "$source_path"
        done
    ' _ {{MODULES}}

[doc("Elaborate one small Lean file or run one Python test file, rejecting missing, empty or multiple selectors.")]
test-file *FILES:
    #!/usr/bin/env bash
    set -euo pipefail
    [ "$#" -eq 1 ] || { echo "test-file: expected exactly one .lean source path" >&2; exit 2; }
    source_path="$1"
    case "$source_path" in
        /*|*..*) echo "test-file: expected a repository-relative Lean source path" >&2; exit 2 ;;
        *.py) exec python3 {{ai_review_ci}}/scripts/test-focus.py --runner pytest --python "$(command -v python3)" --file "$source_path" ;;
        *.lean) ;;
        *) echo "test-file: expected one .lean or .py source path" >&2; exit 2 ;;
    esac
    [ -f "$source_path" ] || { echo "test-file: no such Lean file: $source_path" >&2; exit 2; }
    [ -s "$source_path" ] || { echo "test-file: an empty source file selects no elaboration case" >&2; exit 2; }
    python3 scripts/lean-source-has-content.py "$source_path" || {
        echo "test-file: an empty or comment-only source file selects no elaboration case" >&2; exit 2
    }
    module="${source_path%.lean}"
    module="${module//\//.}"
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    echo "test-file: $module (LEAN_TEST_TIMEOUT=${LEAN_TEST_TIMEOUT:-60s})"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    export LEAN_ADMISSION_BUDGET="${LEAN_TEST_TIMEOUT:-60s}"
    scripts/beam-release-workspace.sh
    if [[ "$source_path" == LeanCategories/* ]]; then
      scripts/lean-admission.sh scripts/build-timing.sh "+$module"
    else
      scripts/lean-admission.sh scripts/build-timing.sh --log lake lean "$source_path"
    fi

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
    export LEAN_ADMISSION_BOUNDARY=delivery
    export LEAN_ADMISSION_BUDGET="${LEAN_GATE_BUDGET:-1h}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
        set -euo pipefail
        scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_lean_admission.py
        scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_foundational_frontier.py
        scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_selector_content.py
        scripts/build-timing.sh --log just cache
        scripts/build-timing.sh
        scripts/build-timing.sh LeanCategories.All
        scripts/build-timing.sh --log just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . lean-no-sorry
        just _lean-vacuity-audit
        just _lean-mathlib-lint-audit
        just _lean-unused-variables
        just _lean-axiom-audit
    '

[private]
doctor:
    @scripts/beam-doctor.sh

[private]
beam *ARGS:
    #!/usr/bin/env bash
    set -euo pipefail
    exec scripts/beam-loop.sh "$@"

[doc("Versioned Beam diagnostics for one repository-relative Lean source path.")]
check-file *FILES:
    #!/usr/bin/env bash
    set -euo pipefail
    [ "$#" -eq 1 ] || { echo "check-file: expected exactly one .lean source path" >&2; exit 2; }
    exec scripts/beam-loop.sh check "$1"

[private]
profile FILE:
    #!/usr/bin/env bash
    set -euo pipefail
    [ "$#" -eq 1 ] || { echo "profile: expected one .lean source path" >&2; exit 2; }
    source_path="$1"
    case "$source_path" in /*|*..*) echo "profile: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "profile: expected one .lean source path" >&2; exit 2 ;; esac
    source scripts/beam-env.sh
    mkdir -p build-logs
    export BUILD_TIMING_INPUT="profile $source_path"
    export LEAN_ADMISSION_BUDGET="${LEAN_PROFILE_BUDGET:-300s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      lake lean "$1" -- -Dtrace.profiler=true -Dtrace.profiler.threshold=50 --profile
    ' _ "$source_path"

[private]
imports MODULE *ARGS:
    #!/usr/bin/env bash
    set -euo pipefail
    source scripts/beam-env.sh
    mod="$1"; shift
    export BUILD_TIMING_INPUT="lake shake --explain $mod $*"
    export LEAN_ADMISSION_BUDGET="${LEAN_IMPORTS_BUDGET:-300s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log lake shake --explain "$@" "$mod"

[private]
lint FILE *ARGS:
    #!/usr/bin/env bash
    set -euo pipefail
    source_path="$1"; shift
    case "$source_path" in /*|*..*) echo "lint: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "lint: expected one .lean source path" >&2; exit 2 ;; esac
    source scripts/beam-env.sh
    export BUILD_TIMING_INPUT="lint $source_path $*"
    export LEAN_ADMISSION_BUDGET="${LEAN_LINT_BUDGET:-300s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log lake lean "$source_path" -- -Dlinter.all=true "$@"

[private]
test-commit *MODULES:
    #!/usr/bin/env bash
    set -euo pipefail
    just test-projection
    sorry_scan="$HOME/ai-review-ci/tool-artifacts/scripts/lean_sorry_scan.py"
    files=( "$@" )
    if [ ${#files[@]} -eq 0 ]; then
      if ! git rev-parse --git-dir >/dev/null 2>&1; then
        echo "test-commit: not a git work tree; refusing to guess a staged set" >&2
        exit 2
      fi
      just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-commit
      while IFS= read -r -d '' f; do files+=("$f"); done < <(git diff --cached --name-only --diff-filter=ACMR -z -- '*.lean')
    fi
    if [ ${#files[@]} -eq 0 ]; then
      echo "test-commit: no staged/selected Lean files; shared non-Lean check already ran"
      exit 0
    fi
    source scripts/beam-env.sh
    build_files=()
    standalone_files=()
    for source_path in "${files[@]}"; do
      case "$source_path" in
        archives/*) echo "test-commit: $source_path is an archived record and is not compiled"; continue ;;
      esac
      case "$source_path" in
        /*|*..*) echo "test-commit: expected repository-relative Lean paths, got: $source_path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-commit: expected .lean source paths, got: $source_path" >&2; exit 2 ;;
      esac
      if ! git cat-file -e ":$source_path" 2>/dev/null; then
        echo "test-commit: no staged blob for $source_path" >&2
        exit 2
      fi
      git show ":$source_path" | python3 "$sorry_scan" --stdin "$source_path" || {
        echo "ERROR: staged source contains sorry declarations: $source_path" >&2
        exit 1
      }
      if ! git diff --quiet -- "$source_path"; then
        echo "test-commit: $source_path differs between the index and the working tree; the staged candidate cannot be compiled from this tree" >&2
        exit 2
      fi
      case "$source_path" in
        LeanCategories/*|BrauerGroup/*) build_files+=("$source_path") ;;
        *) echo "test-commit: $source_path is outside the package library; it will be elaborated standalone" >&2
           standalone_files+=("$source_path") ;;
      esac
    done
    if [ -n "$(git diff --name-only -- '*.lean')" ]; then
      echo "test-commit: the working tree has unstaged Lean changes; the staged candidate is not isolated" >&2
      git diff --name-only -- '*.lean' >&2
      exit 2
    fi
    if [ -n "$(git ls-files --others --exclude-standard -- '*.lean')" ]; then
      echo "test-commit: untracked Lean files are present; the staged candidate is not isolated" >&2
      git ls-files --others --exclude-standard -- '*.lean' >&2
      exit 2
    fi
    echo "test-commit: index checked for: ${files[*]}"
    if [ ${#build_files[@]} -eq 0 ] && [ ${#standalone_files[@]} -eq 0 ]; then
      echo "test-commit: no staged Lean file matches the working tree; nothing to compile"
      exit 0
    fi
    export BUILD_TIMING_INPUT="test-commit ${build_files[*]} ${standalone_files[*]}"
    export LEAN_ADMISSION_BUDGET="${LEAN_COMMIT_BUDGET:-120s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      targets=()
      standalone=()
      for source_path in "$@"; do
        case "$source_path" in
          LeanCategories/*|BrauerGroup/*)
            module="${source_path%.lean}"; module="${module//\//.}"
            targets+=("+$module") ;;
          *) standalone+=("$source_path") ;;
        esac
      done
      if [ ${#targets[@]} -gt 0 ]; then
        echo "test-commit: compile ${targets[*]}"
        lake build --no-ansi "${targets[@]}"
      fi
      for source_path in "${standalone[@]}"; do
        echo "test-commit: elaborate standalone $source_path"
        lake lean "$source_path"
      done
    ' _ "${build_files[@]}" "${standalone_files[@]}"

[private]
test-prepare TARGET:
    #!/usr/bin/env bash
    set -euo pipefail
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    [ "$#" -eq 1 ] || { echo "test-prepare: expected one .lean source path" >&2; exit 2; }
    source_path="$1"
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
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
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
    #!/usr/bin/env bash
    set -euo pipefail
    export LEAN_ADMISSION_BUDGET="${LEAN_REFERENCE_GRAPH_BUDGET:-300s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    REFERENCE_GRAPH_WRITE=1 scripts/lean-admission.sh scripts/build-timing.sh --log lake lean scripts/reference_graph.lean

[private]
publish-prove2me *ARGS:
    @python3 scripts/publish_prove2me.py {{ARGS}}

[private]
foundational-frontier:
    @python3 scripts/foundational_frontier.py > FOUNDATIONAL_FRONTIER.md

[private]
_lean-axiom-audit:
    @LEAN_BATCH_BUDGET="${LEAN_AXIOM_AUDIT_BUDGET:-600s}" scripts/build-timing.sh --log lake lean LeanCategories/Tools/AxiomAudit.lean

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
    #!/usr/bin/env bash
    set -euo pipefail
    just test-projection
    refs=/dev/null
    if [ -n "${AI_REVIEW_CI_PRE_PUSH_REMOTE+x}" ]; then
      refs="$(mktemp)"
      trap 'rm -f -- "$refs"' EXIT
      cat > "$refs"
    fi
    if ! BEAM_ENV_ROOT="$PWD" bash scripts/lean-toolchain-bin.sh >/dev/null 2>&1; then
      just -f {{ai_review_ci}}/justfiles/lean.just -d . test-push < "$refs"
      exit 0
    fi
    export BUILD_TIMING_INPUT="test-push $(git rev-parse HEAD)"
    export LEAN_ADMISSION_BUDGET="${LEAN_PUSH_BUDGET:-600s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    source scripts/beam-env.sh
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      now_ms=$(awk "{printf \"%.0f\", \$1 * 1000}" /proc/uptime)
      seconds=$(( (LEAN_ADMISSION_ENTRY_MS + LEAN_ADMISSION_BUDGET_MS - now_ms) / 1000 - 5 ))
      export AI_REVIEW_CI_LOCAL_BUDGET=$(( seconds > 0 ? seconds : 0 ))
      export AI_REVIEW_CI_HEAVY_GATE_HELD="${LEAN_ADMISSION_TOKEN%%-*}"
      output="$(mktemp)"
      trap '"'"'rm -f -- "$output"'"'"' EXIT
      just -f {{ai_review_ci}}/justfiles/lean.just -d . test-push < "$1" 2>&1 | tee "$output"
      if grep -q "^No result: Lean:" "$output"; then
        echo "test-push: no result within $LEAN_ADMISSION_BUDGET; this push is not checked" >&2
        exit 1
      fi
    ' _ "$refs"

[private]
test-registry-consumer:
    #!/usr/bin/env bash
    set -euo pipefail
    export LEAN_ADMISSION_BOUNDARY=delivery
    export LEAN_ADMISSION_BUDGET="${LEAN_GATE_BUDGET:-1h}"
    export BUILD_TIMING_INPUT="Integration/RegistryConsumer"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c 'cd Integration/RegistryConsumer && lake exe cache get && lake build --no-ansi'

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
