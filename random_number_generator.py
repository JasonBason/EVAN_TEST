#!/usr/bin/env python3
"""Random Number Generator Script"""

import random
import argparse


def generate_random_number(min_val: int = 1, max_val: int = 100) -> int:
    """Generate a random integer between min_val and max_val (inclusive)."""
    return random.randint(min_val, max_val)


def generate_random_float(min_val: float = 0.0, max_val: float = 1.0) -> float:
    """Generate a random float between min_val and max_val."""
    return random.uniform(min_val, max_val)


def generate_multiple(count: int, min_val: int = 1, max_val: int = 100) -> list[int]:
    """Generate multiple random integers."""
    return [random.randint(min_val, max_val) for _ in range(count)]


def main():
    parser = argparse.ArgumentParser(description="Generate random numbers")
    parser.add_argument("--min", type=int, default=1, help="Minimum value (default: 1)")
    parser.add_argument("--max", type=int, default=100, help="Maximum value (default: 100)")
    parser.add_argument("--count", type=int, default=1, help="Number of random values to generate (default: 1)")
    parser.add_argument("--float", action="store_true", help="Generate floating-point numbers")
    
    args = parser.parse_args()
    
    if args.count == 1:
        if args.float:
            result = generate_random_float(args.min, args.max)
        else:
            result = generate_random_number(args.min, args.max)
        print(f"Random number: {result}")
    else:
        if args.float:
            results = [generate_random_float(args.min, args.max) for _ in range(args.count)]
        else:
            results = generate_multiple(args.count, args.min, args.max)
        print(f"Random numbers: {results}")


if __name__ == "__main__":
    main()
