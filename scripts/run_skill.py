#!/usr/bin/env python3
"""Python runner and input validator for tst-tdd-red-green-refactor."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "109",
  "slug": "tst-tdd-red-green-refactor",
  "title": "Test-Driven Development (Red-Green-Refactor) Workflow",
  "description": "Applies strict Red-Green-Refactor Test-Driven Development in small vertical slices, writing a failing test first, implementing the simplest passing code, and refactoring under green tests.",
  "category": "Testing, Debugging & Quality",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Requirement Slice",
      "detail": "Concrete behavior or acceptance criterion to implement next."
    },
    {
      "field": "Public Interface",
      "detail": "Expected function signature, class method, or endpoint contract."
    },
    {
      "field": "Test Command",
      "detail": "Fast watch or single-file test runner command (e.g., `vitest run <file>`, `pytest <file>`)."
    },
    {
      "field": "Existing Suite",
      "detail": "Current tests that must remain green throughout the cycle."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Decompose Requirement into Baby Steps",
      "actions": [
        "Break the feature into an ordered list of small behaviors (degenerate case, basic happy path, edge cases, error handling).",
        "Pick the simplest next slice rather than trying to test the entire feature at once."
      ]
    },
    {
      "stepTitle": "Red - Write One Failing Test and Observe Failure",
      "actions": [
        "Write a clear, focused test describing the expected behavior of the next slice.",
        "Run the test runner and confirm it fails with the expected assertion or missing-behavior error."
      ]
    },
    {
      "stepTitle": "Green - Implement Minimal Passing Code",
      "actions": [
        "Write the simplest production code that satisfies the failing test and all existing tests.",
        "Run the test suite and confirm 100% pass before touching anything else."
      ]
    },
    {
      "stepTitle": "Refactor - Improve Design Under Green Protection",
      "actions": [
        "Eliminate duplication, clarify names, and extract helpers in both production and test code.",
        "Re-run tests after each refactor step to ensure behavior never regresses."
      ]
    },
    {
      "stepTitle": "Repeat Until All Slices Complete",
      "actions": [
        "Select the next edge case or requirement slice and repeat Red-Green-Refactor.",
        "Run the full module/project suite at the end to confirm zero regressions."
      ]
    }
  ],
  "rules": [
    "Red-First Law: No production behavior is added without a failing test demanding it.",
    "Minimal-Green Rule: Do not add speculative flags, abstractions, or untested branches during the Green phase.",
    "Green-Only Refactor Rule: Never refactor while tests are red."
  ],
  "pitfalls": [
    "Writing 10 tests upfront before any implementation, losing rapid feedback.",
    "Skipping the Red run and never noticing the test passes even when the feature is broken.",
    "Mixing refactoring with adding new behavior in the same unverified edit."
  ],
  "checklist": [
    "Incremental tests written before corresponding implementation code.",
    "Verified failing Red state observed prior to each implementation step.",
    "Clean, refactored implementation with zero unused code or speculative branches.",
    "Full test suite passing after final refactor."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
