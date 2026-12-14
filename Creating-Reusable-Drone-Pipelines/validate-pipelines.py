#!/usr/bin/env python3
"""Validate all .drone.yml pipeline files across project repositories."""

import glob
import sys
import yaml

def main():
    files = sorted(glob.glob("repositories/*/.drone.yml"))
    if not files:
        print("No .drone.yml files found under repositories/")
        sys.exit(1)

    all_ok = True
    for path in files:
        try:
            with open(path) as f:
                data = yaml.safe_load(f)
            step_names = [s["name"] for s in data.get("steps", [])]
            print(f"PASS {path}: kind={data.get('kind')}, steps={step_names}")
        except yaml.YAMLError as exc:
            print(f"FAIL {path}: {exc}")
            all_ok = False

    sys.exit(0 if all_ok else 1)

if __name__ == "__main__":
    main()
