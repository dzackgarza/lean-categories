
set dotenv-load := true

ai_review_ci := env_var("HOME") / "ai-review-ci"

[private]
default:
    @just --list

[private]
update:
    @MATHLIB_NO_CACHE_ON_UPDATE=1 lake update


[private]
build:
    @scripts/cache-get.sh
    @scripts/build-timing.sh

[private]
cache:
    @scripts/cache-get.sh

[private]
loop +MODULES:
    #!/usr/bin/env bash
    set -euo pipefail
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"
    lock_dir="$common_dir/.tmp"; mkdir -p "$lock_dir"
    lock="$lock_dir/lean.lock"
    export BUILD_TIMING_INPUT="{{MODULES}}"
    flock "$lock" scripts/build-timing.sh --log bash -c '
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

[doc("Elaborate one Lean source path and only its import closure (60s default bound).")]
test-file FILE:
    #!/usr/bin/env bash
    set -euo pipefail
    source_path="{{FILE}}"
    case "$source_path" in
        /*|*..*) echo "test-file: expected a repository-relative Lean source path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-file: expected one .lean source path" >&2; exit 2 ;;
    esac
    if [ ! -f "$source_path" ]; then
        echo "test-file: no such Lean source file: $source_path" >&2
        exit 2
    fi
    module="${source_path%.lean}"
    module="${module//\//.}"
    export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
    lean_bin="$(scripts/lean-toolchain-bin.sh)"
    export PATH="$lean_bin:$PATH"
    export TMPDIR="${TMPDIR:-$PWD/.tmp}"
    mkdir -p .tmp "$TMPDIR"
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"
    lock_dir="$common_dir/.tmp"
    mkdir -p "$lock_dir"
    lock="$lock_dir/lean.lock"
    budget="${LEAN_TEST_TIMEOUT:-60s}"
    echo "test-file: $module (LEAN_TEST_TIMEOUT=$budget lock=$lock)"
    start_ns=$(date +%s%N)
    acquired="$TMPDIR/test-file.lock-acquired.$$"
    rm -f "$acquired"
    set +e
    timeout --signal=TERM "$budget" bash -c '
      flock 9
      echo "acquired" > "$1"
      echo "test-file: lock acquired"
      exec scripts/build-timing.sh "+$2"
    ' _ "$acquired" "$module" 9>"$lock"
    rc=$?
    set -e
    end_ns=$(date +%s%N)
    elapsed_ms=$(( (end_ns - start_ns) / 1000000 ))
    if [ "$rc" -eq 124 ] && [ ! -f "$acquired" ]; then
      echo "test-file: timed out waiting for Lean admission lock after ${budget} (elapsed_ms=${elapsed_ms})" >&2
    elif [ "$rc" -eq 124 ]; then
      echo "test-file: timed out during Lean producer after lock acquisition (elapsed_ms=${elapsed_ms})" >&2
    fi
    rm -f "$acquired"
    echo "test-file: exit=$rc elapsed_ms=${elapsed_ms}"
    exit "$rc"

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
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"
    lock_dir="$common_dir/.tmp"; mkdir -p "$lock_dir"
    lock="$lock_dir/lean.lock"
    echo "test: admission lock=$lock"
    flock "$lock" scripts/build-timing.sh --log bash -c '
        set -euo pipefail
        scripts/cache-get.sh
        scripts/build-timing.sh
        just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . lean-no-sorry
        just _lean-vacuity-audit
        just _lean-mathlib-lint-audit
        just _lean-unused-variables
        just _lean-axiom-audit
    '

[doc("Check pinned toolchain, shared store, Beam readiness and resources.")]
[private]
doctor:
    @scripts/beam-doctor.sh

[doc("Run a pinned Lean Beam command against this workspace (or BEAM_WORKSPACE_ROOT).")]
[private]
beam *ARGS:
    @scripts/beam-loop.sh {{ARGS}}

[doc("Versioned Beam diagnostics for one repository-relative Lean source path.")]
check-file FILE:
    @scripts/beam-loop.sh check {{FILE}}

[doc("Profile elaboration for one Lean source path with Lean profiler options.")]
[private]
profile FILE:
    #!/usr/bin/env bash
    set -euo pipefail
    source_path="{{FILE}}"
    case "$source_path" in /*|*..*) echo "profile: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "profile: expected one .lean source path" >&2; exit 2 ;; esac
    module="${source_path%.lean}"; module="${module//\//.}"
    source scripts/beam-env.sh
    mkdir -p build-logs
    export BUILD_TIMING_INPUT="profile $source_path"
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"; mkdir -p "$common_dir/.tmp"
    flock "$common_dir/.tmp/lean.lock" scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      lake env lean -Dtrace.profiler=true -Dtrace.profiler.threshold=50 -Dpp.profiler=true "$1"
    ' _ "$source_path"

[doc("Explain semantic imports for a module (lake shake --explain; no --fix).")]
[private]
imports MODULE *ARGS:
    #!/usr/bin/env bash
    set -euo pipefail
    source scripts/beam-env.sh
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"; mkdir -p "$common_dir/.tmp"
    export BUILD_TIMING_INPUT="lake shake --explain {{MODULE}} {{ARGS}}"
    flock "$common_dir/.tmp/lean.lock" scripts/build-timing.sh --log lake shake --explain {{ARGS}} {{MODULE}}

[doc("Run structured Lean linter diagnostics for one source path.")]
[private]
lint FILE *ARGS:
    #!/usr/bin/env bash
    set -euo pipefail
    source_path="{{FILE}}"
    case "$source_path" in /*|*..*) echo "lint: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "lint: expected one .lean source path" >&2; exit 2 ;; esac
    source scripts/beam-env.sh
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"; mkdir -p "$common_dir/.tmp"
    export BUILD_TIMING_INPUT="lint $source_path {{ARGS}}"
    flock "$common_dir/.tmp/lean.lock" scripts/build-timing.sh --log lake env lean -Dlinter.all=true {{ARGS}} "$source_path"

[doc("Focused incremental batch verification for changed/selected modules.")]
[private]
test-commit *MODULES:
    #!/usr/bin/env bash
    set -euo pipefail
    source scripts/beam-env.sh
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"; mkdir -p "$common_dir/.tmp"
    files=( {{MODULES}} )
    if [ ${#files[@]} -eq 0 ]; then
      while IFS= read -r -d '' f; do files+=("$f"); done < <(git diff --cached --name-only --diff-filter=ACMR -z -- '*.lean')
    fi
    if [ ${#files[@]} -eq 0 ]; then
      echo "test-commit: no staged/selected Lean files; nothing to check"
      exit 0
    fi
    export BUILD_TIMING_INPUT="test-commit ${files[*]}"
    flock "$common_dir/.tmp/lean.lock" scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      for source_path in "$@"; do
        case "$source_path" in /*|*..*) echo "test-commit: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "test-commit: expected .lean source paths" >&2; exit 2 ;; esac
        module="${source_path%.lean}"; module="${module//\//.}"
        echo "test-commit: $module"
        lake build --no-ansi "+$module"
      done
    ' _ "${files[@]}

[private]
test-ci: test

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

[doc("Affected importers, independent formal checks and relevant catalogue integration.")]
[private]
test-push *MODULES:
    #!/usr/bin/env bash
    set -euo pipefail
    source scripts/beam-env.sh
    common_dir="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || pwd)"; mkdir -p "$common_dir/.tmp"
    files=( {{MODULES}} )
    if [ ${#files[@]} -eq 0 ] && [ ! -t 0 ]; then
      # pre-push hook passes ref lines on stdin: <local ref> <local sha> <remote ref> <remote sha>
      while read -r local_ref local_sha remote_ref remote_sha; do
        [ -n "${local_sha:-}" ] || continue
        [ "${local_sha}" = "0000000000000000000000000000000000000000" ] && continue
        if [ -z "${remote_sha:-}" ] || [ "${remote_sha}" = "0000000000000000000000000000000000000000" ]; then
          range="$local_sha"
        else
          range="${remote_sha}..${local_sha}"
        fi
        while IFS= read -r -d '' f; do files+=("$f"); done < <(git diff --name-only --diff-filter=ACMR -z "$range" -- '*.lean' 2>/dev/null || true)
      done
    fi
    if [ ${#files[@]} -gt 0 ]; then
      mapfile -t files < <(printf '%s\n' "${files[@]}" | awk '!seen[$0]++')
    fi
    if [ ${#files[@]} -eq 0 ]; then
      echo "test-push: no outgoing/selected Lean files; running no-sorry scan only"
      just -f {{ai_review_ci}}/justfiles/lean.just -d . lean-no-sorry
      exit 0
    fi
    export BUILD_TIMING_INPUT="test-push ${files[*]}"
    flock "$common_dir/.tmp/lean.lock" scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      for source_path in "$@"; do
        case "$source_path" in /*|*..*) echo "test-push: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "test-push: expected .lean source paths" >&2; exit 2 ;; esac
        module="${source_path%.lean}"; module="${module//\//.}"
        echo "test-push: build $module"
        lake build --no-ansi "+$module"
        echo "test-push: check $module"
        lake env lean -c "${TMPDIR:-$PWD/.tmp}/lean-c.$$.c" "$source_path"
      done
      just -f {{ai_review_ci}}/justfiles/lean.just -d . lean-no-sorry
    ' _ "${files[@]}"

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
