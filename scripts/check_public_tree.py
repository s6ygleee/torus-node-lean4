#!/usr/bin/env python3
"""Fail when the public release tree contains private development traces.

The check covers every file admitted by the release manifest, including
nonignored untracked files, plus Git commit metadata. It deliberately does not
rewrite files.
"""

from __future__ import annotations

import struct
import subprocess
from pathlib import Path

from release_scope_policy import allowed


ROOT = Path(__file__).resolve().parents[1]
SKIP_PARTS = {".git", ".lake", "verification-output", "__pycache__", "reproduced"}
SKIP_FILES = {"SHA256SUMS.txt"}
SKIP_SUFFIXES = {".olean", ".ilean", ".pyc"}

# Split tokens keep the scanner from matching its own source bytes.
FORBIDDEN = [
    "cl" + "aude",
    "co" + "dex",
    "chat" + "gpt",
    "open" + "ai",
    "anth" + "ropic",
    "gpt" + "-image",
    "trained" + "algorithmicmedia",
    "agent" + "_handoff",
    "integration" + "_handoff",
    "paper_source" + "_provenance",
]
PRIVATE_PATH = "c:" + chr(92) + "users" + chr(92) + "userk"
PNG_FORBIDDEN_CHUNKS = {b"tEXt", b"zTXt", b"iTXt", b"eXIf", b"caBX"}
PNG_STANDARD_CHUNKS = {
    b"IHDR", b"PLTE", b"IDAT", b"IEND", b"tRNS", b"cHRM", b"gAMA",
    b"iCCP", b"sBIT", b"sRGB", b"pHYs", b"tIME", b"bKGD", b"hIST", b"sPLT",
}


def public_candidate_files() -> list[Path]:
    def included(path: Path) -> bool:
        relative = path.relative_to(ROOT)
        return (
            path.is_file()
            and not SKIP_PARTS.intersection(relative.parts)
            and path.name not in SKIP_FILES
            and path.suffix not in SKIP_SUFFIXES
            and allowed(relative)
        )

    try:
        output = subprocess.check_output(
            [
                "git", "-C", str(ROOT), "ls-files", "--cached", "--others",
                "--exclude-standard", "-z",
            ],
            stderr=subprocess.DEVNULL,
        )
        names = [name for name in output.decode("utf-8").split(chr(0)) if name]
        return [path for name in names if included(path := ROOT / name)]
    except (OSError, subprocess.CalledProcessError, UnicodeDecodeError):
        return [path for path in ROOT.rglob("*") if included(path)]


def png_chunks(data: bytes) -> list[bytes]:
    signature = bytes([137, 80, 78, 71, 13, 10, 26, 10])
    if not data.startswith(signature):
        return []
    chunks, offset = [], 8
    while offset + 12 <= len(data):
        length = struct.unpack(">I", data[offset : offset + 4])[0]
        kind = data[offset + 4 : offset + 8]
        end = offset + 12 + length
        if end > len(data):
            raise ValueError("truncated PNG chunk")
        chunks.append(kind)
        offset = end
        if kind == b"IEND":
            break
    return chunks


def scan_history() -> list[str]:
    try:
        raw = subprocess.check_output(
            ["git", "-C", str(ROOT), "log", "--format=%an%x00%ae%x00%s%x00%b"],
            stderr=subprocess.DEVNULL,
        ).lower()
    except (OSError, subprocess.CalledProcessError):
        return []
    return [token for token in FORBIDDEN if token.encode("ascii") in raw]


def main() -> int:
    problems: list[str] = []
    lower_tokens = [(token, token.encode("ascii")) for token in FORBIDDEN]
    files = public_candidate_files()
    for path in files:
        relative = path.relative_to(ROOT).as_posix()
        lower_path = relative.lower()
        for token in FORBIDDEN:
            if token in lower_path:
                problems.append(f"forbidden path token {token!r}: {relative}")
        try:
            data = path.read_bytes()
        except OSError as error:
            problems.append(f"unreadable file {relative}: {error}")
            continue
        lower = data.lower()
        for token, encoded in lower_tokens:
            if encoded in lower:
                problems.append(f"forbidden content token {token!r}: {relative}")
        if PRIVATE_PATH.encode("ascii") in lower.replace(b"/", bytes([92])):
            problems.append(f"private absolute path: {relative}")
        if path.suffix.lower() == ".png":
            try:
                chunks = png_chunks(data)
            except ValueError as error:
                problems.append(f"invalid PNG {relative}: {error}")
                continue
            forbidden = sorted(set(chunks) & PNG_FORBIDDEN_CHUNKS)
            unknown = sorted(set(chunks) - PNG_STANDARD_CHUNKS)
            if forbidden:
                problems.append(f"metadata chunks {forbidden}: {relative}")
            if unknown:
                problems.append(f"nonstandard PNG chunks {unknown}: {relative}")
    for token in scan_history():
        problems.append(f"forbidden token {token!r} in Git history metadata")
    if problems:
        print("public tree hygiene failure")
        for problem in sorted(set(problems)):
            print(f"- {problem}")
        return 1
    print(f"public tree hygiene passed for {len(files)} manifest candidates")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
