#!/usr/bin/env python3
"""Reject files outside the declared public archive scope."""

from __future__ import annotations

from make_release_manifest import ROOT, candidate_paths, included
from release_scope_policy import issues


def main() -> int:
    candidates = [path for path in candidate_paths() if included(path)]
    problems = issues(ROOT, candidates)
    if problems:
        print("release scope failure")
        for problem in problems:
            print(f"- {problem}")
        return 1
    print(f"release scope passed for {len(candidates)} candidate files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
