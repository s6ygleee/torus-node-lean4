"""Write deterministic SHA-256 checksums for distributable repository files."""

from __future__ import annotations

import hashlib
import argparse
from pathlib import Path
import subprocess

from release_scope_policy import issues


ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "SHA256SUMS.txt"
EXCLUDED_PARTS = {".git", ".lake", "__pycache__", "verification-output", "reproduced"}
EXCLUDED_FILES = {OUTPUT.name}


def included(path: Path) -> bool:
    relative = path.relative_to(ROOT)
    return (
        path.is_file()
        and not EXCLUDED_PARTS.intersection(relative.parts)
        and path.name not in EXCLUDED_FILES
        and path.suffix not in {".olean", ".ilean", ".pyc"}
    )


def digest(path: Path) -> str:
    value = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            value.update(block)
    return value.hexdigest()


def candidate_paths() -> list[Path]:
    """Return the publication tree, with or without an initialized Git worktree."""
    result = subprocess.run(
        [
            "git",
            "-C",
            str(ROOT),
            "ls-files",
            "--cached",
            "--others",
            "--exclude-standard",
            "-z",
        ],
        check=False,
        capture_output=True,
    )
    if result.returncode == 0:
        listed = result.stdout.decode("utf-8").split("\0")
        return [ROOT / relative for relative in listed if relative]
    return list(ROOT.rglob("*"))


def rendered_manifest() -> str:
    paths = sorted(
        (path for path in candidate_paths() if included(path)),
        key=lambda path: path.relative_to(ROOT).as_posix(),
    )
    problems = issues(ROOT, paths)
    if problems:
        raise SystemExit(
            "release scope failure:\n" + "\n".join(f"- {item}" for item in problems)
        )
    lines = [
        f"{digest(path)}  {path.relative_to(ROOT).as_posix()}" for path in paths
    ]
    return "\n".join(lines) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    rendered = rendered_manifest()
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != rendered:
            raise SystemExit("SHA256SUMS.txt is missing or stale")
        print("SHA256SUMS.txt is current")
        return
    OUTPUT.write_text(rendered, encoding="utf-8", newline="\n")
    print(f"wrote {OUTPUT.name}: {len(rendered.splitlines())} files")


if __name__ == "__main__":
    main()

