#!/usr/bin/env python3
"""Placeholder UDP client for the echo lab scaffold."""

from __future__ import annotations

import argparse


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Placeholder UDP client.")
    parser.add_argument("--host", default="127.0.0.1", help="Server address")
    parser.add_argument("--port", type=int, default=5001, help="Server port")
    parser.add_argument("--message", default="hello", help="Payload to send")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    # TODO: implement the actual UDP client during the lab exercise.
    print(f"UDP client placeholder targeting {args.host}:{args.port} with {args.message!r}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())