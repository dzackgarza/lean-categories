
set dotenv-load := true
set positional-arguments := true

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
            lake env lean "$source_path"
        done
    ' _ {{MODULES}}

[doc("Elaborate one small Lean file, rejecting missing, empty or multiple selectors.")]
test-file *FILES:
    #!/usr/bin/env bash
    set -euo pipefail
    [ "$#" -eq 1 ] || { echo "test-file: expected exactly one .lean source path" >&2; exit 2; }
    source_path="$1"
    case "$source_path" in
        /*|*..*) echo "test-file: expected a repository-relative Lean source path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-file: expected one .lean source path" >&2; exit 2 ;;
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
      scripts/lean-admission.sh scripts/build-timing.sh --log lake env lean "$source_path"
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
    # The complete gate is the delivery boundary, not an ordinary edit-loop producer.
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
      lake env lean -Dtrace.profiler=true -Dtrace.profiler.threshold=50 --profile "$1"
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
    scripts/lean-admission.sh scripts/build-timing.sh --log lake env lean -Dlinter.all=true "$@" "$source_path"

[private]
test-commit *MODULES:
    #!/usr/bin/env bash
    # Layer 2 (constitution E1/E4, issue #248): cheap, bounded checks of the
    # staged index. Non-Lean syntax goes through the shared checker; Lean blobs
    # are scanned in the index and compiled only when the working tree matches
    # the staged content, so unstaged work cannot make this gate green for
    # something else.
    set -euo pipefail
    source scripts/beam-env.sh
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
    build_files=()
    standalone_files=()
    for source_path in "${files[@]}"; do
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
        LeanCategories/*) build_files+=("$source_path") ;;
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
      for source_path in "$@"; do
        case "$source_path" in
          LeanCategories/*)
            module="${source_path%.lean}"; module="${module//\//.}"
            echo "test-commit: compile $module"
            lake build --no-ansi "+$module" ;;
          *)
            echo "test-commit: elaborate standalone $source_path"
            lake env lean "$source_path" ;;
        esac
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
    scripts/lean-admission.sh scripts/build-timing.sh --log lake env lean scripts/reference_graph.lean

[private]
publish-prove2me *ARGS:
    @python3 scripts/publish_prove2me.py {{ARGS}}

[private]
foundational-frontier:
    @python3 scripts/foundational_frontier.py > FOUNDATIONAL_FRONTIER.md

[private]
_lean-axiom-audit:
    @LEAN_BATCH_BUDGET="${LEAN_AXIOM_AUDIT_BUDGET:-600s}" scripts/build-timing.sh --log lake env lean LeanCategories/Tools/AxiomAudit.lean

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
test-push *MODULES:
    #!/usr/bin/env bash
    # Layer 3 (issue #248): bounded checks of the outgoing committed diff. The
    # ref lines arrive on stdin from the shared ai-review-ci pre-push hook
    # (<local ref> <local sha> <remote ref> <remote sha>). An unusable range is
    # an error, never a vacuous green.
    set -euo pipefail
    source scripts/beam-env.sh
    sorry_scan="$HOME/ai-review-ci/tool-artifacts/scripts/lean_sorry_scan.py"
    git rev-parse --git-dir >/dev/null 2>&1 || { echo "test-push: not a git work tree" >&2; exit 2; }
    files=( "$@" )
    head_sha="$(git rev-parse HEAD)"
    if [ -n "$(git diff --name-only HEAD -- '*.lean')" ]; then
      echo "test-push: the working tree has Lean changes not present in the candidate $head_sha" >&2
      git diff --name-only HEAD -- '*.lean' >&2
      exit 2
    fi
    if [ -n "$(git ls-files --others --exclude-standard -- '*.lean')" ]; then
      echo "test-push: untracked Lean files are present; the candidate is not isolated" >&2
      git ls-files --others --exclude-standard -- '*.lean' >&2
      exit 2
    fi
    if [ ${#files[@]} -eq 0 ] && [ ! -t 0 ]; then
      refs="$(mktemp)"
      trap 'rm -f -- "$refs"' EXIT
      cat > "$refs"
      if [ ! -s "$refs" ]; then
        echo "test-push: no ref lines on stdin; refusing to guess the outgoing candidate" >&2
        exit 2
      fi
      just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-push < "$refs"
      while read -r local_ref local_sha remote_ref remote_sha; do
        [ -n "${local_ref:-}" ] || continue
        case "$local_sha" in ''|*[!0-9a-fA-F]*) echo "test-push: invalid outgoing sha: '$local_sha'" >&2; exit 2 ;; esac
        [ "${local_sha}" = "0000000000000000000000000000000000000000" ] && continue
        git cat-file -e "${local_sha}^{commit}" 2>/dev/null || { echo "test-push: unresolved outgoing sha: $local_sha" >&2; exit 2; }
        [ "$local_sha" = "$head_sha" ] || {
          echo "test-push: pushed candidate $local_sha is not the checked-out HEAD $head_sha; check it out before pushing" >&2
          exit 2
        }
        if [ -z "${remote_sha:-}" ] || [ "${remote_sha}" = "0000000000000000000000000000000000000000" ]; then
          # A new branch has no remote base in the pre-push line. Select the
          # outgoing commits against every remote-tracking ref, then diff from
          # the parent of the oldest one; a single sha would diff the working
          # tree and silently select nothing.
          first="$(git rev-list --reverse "$local_sha" --not --remotes --topo-order | head -1)"
          if [ -z "$first" ]; then
            echo "test-push: no outgoing commits for $local_sha; nothing new to check"
            continue
          fi
          if base="$(git rev-parse "$first^" 2>/dev/null)"; then
            range="$base..$local_sha"
          else
            range="4b825dc642cb6eb9a060e54bf8d69288fbee4904..$local_sha"
          fi
        else
          git cat-file -e "${remote_sha}^{commit}" 2>/dev/null || { echo "test-push: unresolved remote sha: $remote_sha" >&2; exit 2; }
          range="${remote_sha}..${local_sha}"
        fi
        while IFS= read -r -d '' f; do files+=("$f"); done < <(git diff --name-only --diff-filter=ACMR -z "$range" -- '*.lean')
      done < "$refs"
    fi
    if [ ${#files[@]} -gt 0 ]; then
      mapfile -t files < <(printf '%s\n' "${files[@]}" | awk '!seen[$0]++')
    fi
    if [ ${#files[@]} -eq 0 ]; then
      echo "test-push: no outgoing/selected Lean files; shared non-Lean and no-sorry checks already ran"
      just -f {{ai_review_ci}}/justfiles/lean.just -d . lean-no-sorry
      exit 0
    fi
    build_files=()
    standalone_files=()
    for source_path in "${files[@]}"; do
      case "$source_path" in
        /*|*..*) echo "test-push: expected repository-relative Lean paths, got: $source_path" >&2; exit 2 ;;
        *.lean) ;;
        *) echo "test-push: expected .lean source paths, got: $source_path" >&2; exit 2 ;;
      esac
      if ! git cat-file -e "${head_sha}:${source_path}" 2>/dev/null; then
        echo "test-push: $source_path is not present in the committed candidate $head_sha" >&2
        exit 2
      fi
      git show "${head_sha}:${source_path}" | python3 "$sorry_scan" --stdin "$source_path" || {
        echo "ERROR: outgoing source contains sorry declarations: $source_path" >&2
        exit 1
      }
      if ! git diff --quiet HEAD -- "$source_path"; then
        echo "test-push: $source_path differs from HEAD; commit it before pushing, or select the committed path" >&2
        exit 2
      fi
      case "$source_path" in
        LeanCategories/*) build_files+=("$source_path") ;;
        *) echo "test-push: $source_path is outside the package library; it will be elaborated standalone" >&2
           standalone_files+=("$source_path") ;;
      esac
    done
    echo "test-push: outgoing Lean files: ${files[*]}"
    importers=()
    for source_path in "${build_files[@]}"; do
      module="${source_path%.lean}"; module="${module//\//.}"
      while IFS= read -r importer; do
        [ -n "$importer" ] && importers+=("$importer")
      done < <(rg -l --glob '*.lean' "(public )?import ${module}\$" LeanCategories 2>/dev/null || true)
    done
    if [ ${#importers[@]} -gt 0 ]; then
      mapfile -t importers < <(printf '%s\n' "${importers[@]}" | awk '!seen[$0]++')
      echo "test-push: direct importing modules: ${importers[*]}"
    else
      echo "test-push: no direct importing modules in LeanCategories"
    fi
    export BUILD_TIMING_INPUT="test-push ${build_files[*]} ${standalone_files[*]}"
    export LEAN_CATEGORIES_PUSH_IMPORTERS="$(printf '%s\n' "${importers[@]}")"
    export LEAN_ADMISSION_BUDGET="${LEAN_PUSH_BUDGET:-600s}"
    entry_ms=$(awk '{printf "%.0f", $1 * 1000}' /proc/uptime)
    export LEAN_ADMISSION_ENTRY_MS="$entry_ms"
    scripts/beam-release-workspace.sh
    scripts/lean-admission.sh scripts/build-timing.sh --log bash -c '
      set -euo pipefail
      tmp="${TMPDIR:-$PWD/.tmp}"
      mkdir -p "$tmp"
      check_file() {
        local source_path="$1" module out
        case "$source_path" in *.lean) ;; *) echo "test-push: not a .lean path: $source_path" >&2; exit 2 ;; esac
        module="${source_path%.lean}"; module="${module//\//.}"
        out="$tmp/lean-push-$$-$(printf "%s" "$module" | tr "/." "__").olean"
        echo "test-push: compile $module"
        lake build --no-ansi "+$module"
        echo "test-push: elaborate $source_path"
        lake env lean -o "$out" "$source_path"
      }
      for source_path in "$@"; do
        case "$source_path" in
          LeanCategories/*) check_file "$source_path" ;;
          *) echo "test-push: elaborate standalone $source_path"
             lake env lean "$source_path" ;;
        esac
      done
      if [ -n "${LEAN_CATEGORIES_PUSH_IMPORTERS:-}" ]; then
        while IFS= read -r importer; do
          [ -n "$importer" ] && check_file "$importer"
        done <<< "$LEAN_CATEGORIES_PUSH_IMPORTERS"
      fi
      just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . lean-no-sorry
    ' _ "${build_files[@]}" "${standalone_files[@]}"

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
