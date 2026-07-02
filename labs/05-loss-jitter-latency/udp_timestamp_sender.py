#!/usr/bin/env python3
"""Placeholder UDP timestamp sender for the impairment lab scaffold."""

from __future__ import annotations

import argparse


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Placeholder UDP timestamp sender.")
    parser.add_argument("--host", default="127.0.0.1", help="Receiver address")
    parser.add_argument("--port", type=int, default=6000, help="Receiver port")
    parser.add_argument("--interval-ms", type=int, default=20, help="Send interval in milliseconds")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    # TODO: implement timestamped sends and loss/jitter observations later.
    print(
        f"Timestamp sender placeholder targeting {args.host}:{args.port} every {args.interval_ms} ms"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())