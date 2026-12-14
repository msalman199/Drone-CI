#!/usr/bin/env python3
"""Validate that every template file under templates/ is syntactically valid
YAML and contains a top-level 'steps' key."""

import sys
import glob
import yaml

def validate_file(path):
    try:
        with open(path, "r") as f:
            data = yaml.safe_load(f)
    except yaml.YAMLError as exc:
        print(f"FAIL {path}: YAML syntax error: {exc}")
        return False

    if not isinstance(data, dict) or "steps" not in data:
        print(f"FAIL {path}: missing top-level 'steps' key")
        return False

    if not isinstance(data["steps"], list) or len(data["steps"]) == 0:
        print(f"FAIL {path}: 'steps' must be a non-empty list")
        return False

    print(f"PASS {path}: valid YAML with {len(data['steps'])} step(s)")
    return True

def main():
    files = sorted(glob.glob("templates/**/*.yml", recursive=True))
    if not files:
        print("No template files found under templates/")
        sys.exit(1)

    results = [validate_file(f) for f in files]

    if all(results):
        print(f"\nAll {len(files)} template files are valid.")
        sys.exit(0)
    else:
        print(f"\n{results.count(False)} of {len(files)} template files failed validation.")
        sys.exit(1)

if __name__ == "__main__":
    main()
