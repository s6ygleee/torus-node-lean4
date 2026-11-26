#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"

# These patterns are forbidden in final formalization.
PATTERN='(^|[^[:alnum:]_])(sorry|admit)([^[:alnum:]_]|$)|axiom[[:space:]]+[A-Za-z0-9_]+'

if grep -RInE --include='*.lean' --exclude='Challenge.lean' "$PATTERN" "$ROOT/lean" > "$REPORT_DIR/placeholders.txt"; then
  fail "Forbidden placeholders/axiom declarations found (see report/placeholders.txt)"
  exit 1
fi

challenge_holes="$(grep -Ec '^[[:space:]]*sorry[[:space:]]*$' "$ROOT/lean/Challenge.lean" || true)"
if [ "$challenge_holes" -ne 7 ]; then
  printf 'Challenge.lean has %s proof holes; expected 7\n' "$challenge_holes" >> "$REPORT_DIR/placeholders.txt"
  fail "Unexpected Challenge.lean proof-hole count"
  exit 1
fi

if grep -nE 'axiom[[:space:]]+[A-Za-z0-9_]+' "$ROOT/lean/Challenge.lean" >> "$REPORT_DIR/placeholders.txt"; then
  fail "Challenge.lean contains a project-local axiom declaration"
  exit 1
fi

: > "$REPORT_DIR/placeholders.txt"
pass "No placeholders outside the seven Comparator challenge holes"
