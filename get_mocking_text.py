#!/usr/bin/env python3

#Usage: python3 get_mocking_text.py --Text "Hello World!"
# https://github.com/dwhiteplume/Mocking-Text-Generator

import argparse
import random

def randomize_case(text, verbose=False):
    result = []
    for char in text:
        if char.isalpha():
            if random.choice([True, False]):
                result.append(char.upper())
                if verbose:
                    print("VERBOSE: True")
            else:
                result.append(char.lower())
                if verbose:
                    print("VERBOSE: False")
        else:
            result.append(char)
            if verbose:
                print("VERBOSE: not letter")
    return ''.join(result)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Randomly alter casing of letters in a string.")
    parser.add_argument("--Text", type=str, required=True, help="Input string to process")
    parser.add_argument("--Verbose", action="store_true", help="Enable verbose output")
    args = parser.parse_args()

    output = randomize_case(args.Text, args.Verbose)
    print(output)
