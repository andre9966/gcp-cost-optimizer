"""GCP Cost Optimizer - analyzes project resources for cost savings."""

import argparse
import subprocess
import json


def get_instances(project_id):
    """List all compute instances in the project."""
    result = subprocess.run(
        ["gcloud", "compute", "instances", "list",
         "--project", project_id, "--format", "json"],
        capture_output=True, text=True
    )
    return json.loads(result.stdout) if result.returncode == 0 else []


def analyze_costs(instances):
    """Analyze instance costs and suggest optimizations."""
    suggestions = []
    for instance in instances:
        machine_type = instance.get("machineType", "").split("/")[-1]
        status = instance.get("status", "")
        name = instance.get("name", "")

        if status == "TERMINATED":
            suggestions.append(f"  - {name}: TERMINATED but still has disks attached")
        elif "n1-standard" in machine_type:
            suggestions.append(f"  - {name}: Consider migrating from {machine_type} to e2-standard")

    return suggestions


def main():
    parser = argparse.ArgumentParser(description="GCP Cost Optimizer")
    parser.add_argument("--project", required=True, help="GCP Project ID")
    args = parser.parse_args()

    print(f"Analyzing project: {args.project}")
    instances = get_instances(args.project)
    print(f"Found {len(instances)} compute instances")

    suggestions = analyze_costs(instances)
    if suggestions:
        print("\\nOptimization suggestions:")
        for s in suggestions:
            print(s)
    else:
        print("\\nNo optimizations found.")


if __name__ == "__main__":
    main()
