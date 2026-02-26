#!/usr/bin/env bash

set -u

WITH_DIFF=0
MAX_DIFF_LINES=200
OUTPUT_FILE=".tmp/skill-architect-context.md"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --with-diff)
      WITH_DIFF=1
      shift
      ;;
    --max-diff-lines)
      if [[ $# -lt 2 ]]; then
        echo "Missing value for --max-diff-lines" >&2
        exit 1
      fi
      MAX_DIFF_LINES="$2"
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

mkdir -p .tmp

append_section() {
  local title="$1"
  local body="$2"
  {
    echo "## ${title}"
    echo
    echo "\`\`\`"
    printf "%s\n" "$body"
    echo "\`\`\`"
    echo
  } >> "$OUTPUT_FILE"
}

safe_run() {
  local label="$1"
  shift
  local output
  if output=$("$@" 2>&1); then
    append_section "$label" "$output"
  else
    append_section "$label" "[degraded] command failed: $*\n$output"
  fi
}

detect_stack() {
  local findings=()
  [[ -f package.json ]] && findings+=("Node.js/JavaScript (package.json)")
  [[ -f tsconfig.json ]] && findings+=("TypeScript (tsconfig.json)")
  [[ -f requirements.txt || -f pyproject.toml || -f setup.py ]] && findings+=("Python")
  [[ -f go.mod ]] && findings+=("Go")
  [[ -f Cargo.toml ]] && findings+=("Rust")
  [[ -f pom.xml || -f build.gradle || -f build.gradle.kts ]] && findings+=("Java/Kotlin")
  [[ -f Gemfile ]] && findings+=("Ruby")
  [[ -f composer.json ]] && findings+=("PHP")

  if [[ ${#findings[@]} -eq 0 ]]; then
    printf "%s\n" "No common stack markers detected."
  else
    printf "%s\n" "${findings[@]}"
  fi
}

risk_hints() {
  local hints=()
  if [[ ! -d .git ]]; then
    hints+=("Repository is not a git working tree or .git is not accessible.")
  fi
  if [[ "$WITH_DIFF" -eq 0 ]]; then
    hints+=("Diff content not included. Re-run with --with-diff for deeper context.")
  fi
  if [[ ! -f README.md ]]; then
    hints+=("README.md not found; project intent may be ambiguous.")
  fi

  if [[ ${#hints[@]} -eq 0 ]]; then
    printf "%s\n" "No immediate context risks detected."
  else
    printf "%s\n" "${hints[@]}"
  fi
}

{
  echo "# Skill Architect Context Snapshot"
  echo
  echo "Generated at: $(date -u "+%Y-%m-%dT%H:%M:%SZ")"
  echo
} > "$OUTPUT_FILE"

append_section "Working Directory" "$(pwd)"
safe_run "Git Summary" git status -sb
safe_run "Change Statistics" git diff --stat
safe_run "Directory Overview" ls -la
append_section "Tech Stack Detection" "$(detect_stack)"
append_section "Risk Hints" "$(risk_hints)"

if [[ "$WITH_DIFF" -eq 1 ]]; then
  safe_run "Diff Preview (limited)" bash -lc "git diff | sed -n \"1,${MAX_DIFF_LINES}p\""
fi

echo "Snapshot written to ${OUTPUT_FILE}"
