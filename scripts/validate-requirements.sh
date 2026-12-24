#!/usr/bin/env bash
set -euo pipefail

test -s README.md
test -s docs/traceability-matrix.md
test -s issues/requirements-samples.md

if ! grep -Eq '^### UC-[A-Z0-9-]+' issues/requirements-samples.md; then
  echo "No UC requirements found in issues/requirements-samples.md." >&2
  exit 1
fi

awk '
  /^### UC-/ {
    if (in_uc && !has_feat) {
      print "UC " uc_id " is missing a FEAT reference." > "/dev/stderr"
      failed = 1
    }
    in_uc = 1
    uc_id = $2
    has_feat = 0
    count++
    next
  }
  /^### / && in_uc {
    if (!has_feat) {
      print "UC " uc_id " is missing a FEAT reference." > "/dev/stderr"
      failed = 1
    }
    in_uc = 0
  }
  in_uc && /FEAT-[0-9]+/ { has_feat = 1 }
  END {
    if (in_uc && !has_feat) {
      print "UC " uc_id " is missing a FEAT reference." > "/dev/stderr"
      failed = 1
    }
    if (count == 0) {
      print "No UC requirements found." > "/dev/stderr"
      failed = 1
    }
    exit failed
  }
' issues/requirements-samples.md

if grep -R -n -E 'OWNER|/blob/main/' README.md .github/ISSUE_TEMPLATE; then
  echo "Found a stale owner or default-branch link." >&2
  exit 1
fi

echo "Requirement documentation and UC-to-FEAT references are valid."
