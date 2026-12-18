import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
