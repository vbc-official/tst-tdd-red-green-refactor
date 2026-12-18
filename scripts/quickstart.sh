#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="109"
SKILL_SLUG="tst-tdd-red-green-refactor"
REPO_URL="https://github.com/vbc-official/tst-tdd-red-green-refactor.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Requirement Slice" "Concrete behavior or acceptance criterion to implement next."
  printf '  - %s: %s\n' "Public Interface" "Expected function signature, class method, or endpoint contract."
  printf '  - %s: %s\n' "Test Command" "Fast watch or single-file test runner command (e.g., `vitest run <file>`, `pytest <file>`)."
  printf '  - %s: %s\n' "Existing Suite" "Current tests that must remain green throughout the cycle."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Incremental tests written before corresponding implementation code."
  printf '%s\n' "2. [ ] Verified failing Red state observed prior to each implementation step."
  printf '%s\n' "3. [ ] Clean, refactored implementation with zero unused code or speculative branches."
  printf '%s\n' "4. [ ] Full test suite passing after final refactor."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Decompose Requirement into Baby Steps"
  printf '   - %s\n' "Break the feature into an ordered list of small behaviors (degenerate case, basic happy path, edge cases, error handling)."
  printf '   - %s\n' "Pick the simplest next slice rather than trying to test the entire feature at once."
  printf '%s\n' "2. Red - Write One Failing Test and Observe Failure"
  printf '   - %s\n' "Write a clear, focused test describing the expected behavior of the next slice."
  printf '   - %s\n' "Run the test runner and confirm it fails with the expected assertion or missing-behavior error."
  printf '%s\n' "3. Green - Implement Minimal Passing Code"
  printf '   - %s\n' "Write the simplest production code that satisfies the failing test and all existing tests."
  printf '   - %s\n' "Run the test suite and confirm 100% pass before touching anything else."
  printf '%s\n' "4. Refactor - Improve Design Under Green Protection"
  printf '   - %s\n' "Eliminate duplication, clarify names, and extract helpers in both production and test code."
  printf '   - %s\n' "Re-run tests after each refactor step to ensure behavior never regresses."
  printf '%s\n' "5. Repeat Until All Slices Complete"
  printf '   - %s\n' "Select the next edge case or requirement slice and repeat Red-Green-Refactor."
  printf '   - %s\n' "Run the full module/project suite at the end to confirm zero regressions."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Red-First Law: No production behavior is added without a failing test demanding it."
  printf '  * %s\n' "Minimal-Green Rule: Do not add speculative flags, abstractions, or untested branches during the Green phase."
  printf '  * %s\n' "Green-Only Refactor Rule: Never refactor while tests are red."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
