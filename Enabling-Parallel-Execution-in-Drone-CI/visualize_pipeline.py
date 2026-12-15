#!/usr/bin/env python3
"""
Pipeline Visualization Tool for Drone CI Parallel Execution

Parses a .drone.yml file, groups steps by dependency level, and reports
which levels can execute in parallel.
"""

import sys
import yaml
from datetime import datetime


def parse_drone_config(config_file):
    """Parse a Drone CI configuration file containing one or more documents."""
    try:
        with open(config_file, "r") as f:
            documents = list(yaml.safe_load_all(f))
        return [doc for doc in documents if isinstance(doc, dict)]
    except FileNotFoundError:
        print(f"Error: file not found: {config_file}")
        return None
    except yaml.YAMLError as e:
        print(f"Error parsing YAML: {e}")
        return None


def analyze_dependencies(steps):
    """Group steps into levels based on depends_on relationships."""
    dependency_graph = {step["name"]: step.get("depends_on", []) for step in steps}
    parallel_groups = []
    processed = set()
    level = 0

    while len(processed) < len(steps):
        current_level = []

        for step in steps:
            step_name = step["name"]
            if step_name in processed:
                continue

            depends_on = dependency_graph[step_name]
            if all(dep in processed for dep in depends_on):
                current_level.append(step_name)

        if current_level:
            parallel_groups.append(
                {
                    "level": level,
                    "steps": current_level,
                    "can_run_parallel": len(current_level) > 1,
                }
            )
            processed.update(current_level)
            level += 1
        else:
            remaining = [s["name"] for s in steps if s["name"] not in processed]
            print(f"Warning: possible circular or missing dependency: {remaining}")
            break

    return parallel_groups


def generate_pipeline_report(pipelines):
    """Generate a structured analysis report for each pipeline document."""
    report = {
        "analysis_date": datetime.now().isoformat(),
        "pipelines": [],
    }

    for pipeline in pipelines:
        if "steps" not in pipeline:
            continue

        pipeline_name = pipeline.get("name", "unnamed")
        steps = pipeline["steps"]

        parallel_groups = analyze_dependencies(steps)

        total_steps = len(steps)
        parallel_steps = sum(
            len(group["steps"]) for group in parallel_groups if group["can_run_parallel"]
        )
        sequential_steps = total_steps - parallel_steps

        pipeline_analysis = {
            "name": pipeline_name,
            "total_steps": total_steps,
            "parallel_groups": parallel_groups,
            "parallelization_potential": {
                "parallel_steps": parallel_steps,
                "sequential_steps": sequential_steps,
                "parallelization_ratio": round(parallel_steps / total_steps * 100, 2)
                if total_steps > 0
                else 0,
            },
        }

        report["pipelines"].append(pipeline_analysis)

    return report


def print_pipeline_visualization(report):
    """Print a readable, formatted view of the pipeline analysis report."""
    print("=" * 80)
    print("DRONE CI PIPELINE PARALLEL EXECUTION ANALYSIS")
    print(f"Analysis date: {report['analysis_date']}")
    print("=" * 80)

    if not report["pipelines"]:
        print("\nNo pipelines with steps were found in the provided file.")
        return

    for pipeline in report["pipelines"]:
        print(f"\nPipeline: {pipeline['name']}")
        print("-" * 50)

        print(f"Total Steps: {pipeline['total_steps']}")
        print(
            f"Parallelization Ratio: "
            f"{pipeline['parallelization_potential']['parallelization_ratio']}%"
        )
        print()

        print("Execution Flow:")
        for group in pipeline["parallel_groups"]:
            level = group["level"]
            steps = group["steps"]
            parallel = group["can_run_parallel"]

            if parallel:
                print(f"  Level {level} (PARALLEL - {len(steps)} steps):")
                for step_name in steps:
                    print(f"    - {step_name}")
            else:
                print(f"  Level {level} (sequential):")
                for step_name in steps:
                    print(f"    - {step_name}")
        print()


def main():
    if len(sys.argv) != 2:
        print("Usage: python3 visualize_pipeline.py <path-to-.drone.yml>")
        sys.exit(1)

    config_file = sys.argv[1]
    pipelines = parse_drone_config(config_file)

    if pipelines is None:
        sys.exit(1)

    if not pipelines:
        print("No valid pipeline documents found in the file.")
        sys.exit(1)

    report = generate_pipeline_report(pipelines)
    print_pipeline_visualization(report)


if __name__ == "__main__":
    main()
