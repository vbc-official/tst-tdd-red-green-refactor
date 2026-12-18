# Test-Driven Development (Red-Green-Refactor) Workflow (Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor))

> **Category / Danh mục:** Testing, Debugging & Quality | **Repository:** `vbc-official/tst-tdd-red-green-refactor` | **License:** MIT

- **EN:** Applies strict Red-Green-Refactor Test-Driven Development in small vertical slices, writing a failing test first, implementing the simplest passing code, and refactoring under green tests.
- **VI:** **Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor)** - Áp dụng TDD Red-Green-Refactor chặt chẽ theo từng lát cắt nhỏ: viết test lỗi trước, cài đặt mã đơn giản nhất để pass và tái cấu trúc dưới nền test xanh.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Test-Driven Development (Red-Green-Refactor) Workflow** (**Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor)**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Building new domain rules, algorithms, state machines, or API endpoints with clear requirements.
- Fixing a well-defined bug where writing the failing test first guarantees the fix actually works.
- Keeping design modular and decoupled by forcing code to be testable from the very first line.

**Sample Prompts (EN / VI):**
- *"Use `tst-tdd-red-green-refactor` to execute Test-Driven Development (Red-Green-Refactor) Workflow for my current project."*
- *"Áp dụng skill `tst-tdd-red-green-refactor` (Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor)) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Test-Driven Development (Red-Green-Refactor) Workflow."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Red: Write the smallest possible failing test for the next requirement increment before writing production code.
- Verify the Red test actually fails for the expected reason (not a syntax or import typo).
- Green: Write the minimal production code needed to make the test pass, without premature over-engineering.
- Refactor: Clean up duplication, naming, and structure only while all tests are green, re-running tests after each edit.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Requirement Slice** | Concrete behavior or acceptance criterion to implement next. |
| **Public Interface** | Expected function signature, class method, or endpoint contract. |
| **Test Command** | Fast watch or single-file test runner command (e.g., `vitest run <file>`, `pytest <file>`). |
| **Existing Suite** | Current tests that must remain green throughout the cycle. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Requirement Slice": "<Concrete behavior or acceptance criterion to imp>",
  "Public Interface": "<Expected function signature, class method, or en>",
  "Test Command": "<Fast watch or single-file test runner command (e>",
  "Existing Suite": "<Current tests that must remain green throughout >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Decompose Requirement into Baby Steps
  - Break the feature into an ordered list of small behaviors (degenerate case, basic happy path, edge cases, error handling).
  - Pick the simplest next slice rather than trying to test the entire feature at once.

### Step 2: Red - Write One Failing Test and Observe Failure
  - Write a clear, focused test describing the expected behavior of the next slice.
  - Run the test runner and confirm it fails with the expected assertion or missing-behavior error.

### Step 3: Green - Implement Minimal Passing Code
  - Write the simplest production code that satisfies the failing test and all existing tests.
  - Run the test suite and confirm 100% pass before touching anything else.

### Step 4: Refactor - Improve Design Under Green Protection
  - Eliminate duplication, clarify names, and extract helpers in both production and test code.
  - Re-run tests after each refactor step to ensure behavior never regresses.

### Step 5: Repeat Until All Slices Complete
  - Select the next edge case or requirement slice and repeat Red-Green-Refactor.
  - Run the full module/project suite at the end to confirm zero regressions.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Red-First Law: No production behavior is added without a failing test demanding it.
- Minimal-Green Rule: Do not add speculative flags, abstractions, or untested branches during the Green phase.
- Green-Only Refactor Rule: Never refactor while tests are red.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing 10 tests upfront before any implementation, losing rapid feedback.
- [!] Skipping the Red run and never noticing the test passes even when the feature is broken.
- [!] Mixing refactoring with adding new behavior in the same unverified edit.

### Verification Checklist
- [ ] Incremental tests written before corresponding implementation code.
- [ ] Verified failing Red state observed prior to each implementation step.
- [ ] Clean, refactored implementation with zero unused code or speculative branches.
- [ ] Full test suite passing after final refactor.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/tst-tdd-red-green-refactor.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\tst-tdd-red-green-refactor` (Windows) or `~/.gemini/config/plugins/tst-tdd-red-green-refactor` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/tst-tdd-red-green-refactor/` into `.agents/skills/tst-tdd-red-green-refactor` or `.claude/skills/tst-tdd-red-green-refactor`.

### Repository Layout / Cấu trúc tệp
```text
tst-tdd-red-green-refactor/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/tst-tdd-red-green-refactor/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
