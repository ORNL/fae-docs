#!/usr/bin/env python3
"""Refuse documentation that names paths on the machine that built it.

The examples under docs/api/ are generated from test runs, and a test run
happens in someone's home directory, under /tmp, on a named host. None of
that belongs in published documentation: it is meaningless to a reader and
identifies the machine. The suite writes relative paths and placeholders
(fae_test_suite/tests/test_lib.sh, doc_sanitize) and the generator normalises
again (generate_examples.py, clean_command_path); this is the check that
nothing got through.

Usage:
    python scripts/check_paths.py docs/api/

Exits 1 and lists every offending line, or exits 0.
"""

import getpass
import re
import socket
import sys
from pathlib import Path

# Absolute locations that only exist on the machine that ran the tests.
_PATTERNS = [
    re.compile(r"(?<![\w.~])/home/[^/\s]+"),
    re.compile(r"(?<![\w.~])/Users/[^/\s]+"),
    re.compile(r"(?<![\w.~])/tmp/"),
    re.compile(r"(?<![\w.~])/private/"),
    re.compile(r"(?<![\w.~])/var/folders/"),
    re.compile(r"\b[A-Za-z]:\\\\?[A-Za-z]"),
]


def _local_names():
    """This machine's user and host names, matched as whole words."""
    names = set()
    for name in (getpass.getuser(), socket.gethostname().split(".")[0]):
        if name and len(name) >= 3 and name not in ("root", "localhost"):
            names.add(re.compile(rf"\b{re.escape(name)}\b", re.IGNORECASE))
    return names


def check(root):
    patterns = _PATTERNS + list(_local_names())
    problems = []
    for path in sorted(Path(root).rglob("*.rst")):
        for number, line in enumerate(path.read_text().splitlines(), start=1):
            for pattern in patterns:
                if pattern.search(line):
                    problems.append(f"{path}:{number}: {line.strip()}")
                    break
    return problems


def main():
    if len(sys.argv) != 2:
        print(__doc__.strip().splitlines()[-3])
        sys.exit(2)
    problems = check(sys.argv[1])
    for problem in problems:
        print(problem)
    if problems:
        print(
            f"\n{len(problems)} line(s) name a machine-specific path or name. "
            "Fix them at the source (the test suite) and regenerate."
        )
        sys.exit(1)
    print("No machine-specific paths found.")


if __name__ == "__main__":
    main()
