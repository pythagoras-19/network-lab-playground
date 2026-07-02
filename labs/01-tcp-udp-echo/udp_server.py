#!/usr/bin/env python3
"""Placeholder UDP server for the echo lab scaffold."""

from __future__ import annotations

import argparse


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Placeholder UDP server.")
    parser.add_argument("--host", default="0.0.0.0", help="Bind address")
    parser.add_argument("--port", type=int, default=5001, help="Bind port")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    # TODO: implement the actual UDP echo server during the lab exercise.
    print(f"UDP server placeholder on {args.host}:{args.port}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())