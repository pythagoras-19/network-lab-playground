#!/usr/bin/env python3
"""Placeholder UDP timestamp receiver for the impairment lab scaffold."""

from __future__ import annotations

import argparse


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Placeholder UDP timestamp receiver.")
    parser.add_argument("--host", default="0.0.0.0", help="Bind address")
    parser.add_argument("--port", type=int, default=6000, help="Bind port")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    # TODO: implement timestamp tracking and simple reporting later.
    print(f"Timestamp receiver placeholder on {args.host}:{args.port}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())