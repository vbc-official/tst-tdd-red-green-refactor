---
name: tst-tdd-red-green-refactor
description: >-
  Use when: Building new domain rules, algorithms, state machines, or API endpoints with clear requirements. Applies strict Red-Green-Refactor Test-Driven Development in small vertical slices, writing a failing test first, implementing the simplest passing code, and refactoring under green tests. Produces: Incremental tests written before corresponding implementation code. | Kích hoạt khi cần: Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor) - Áp dụng TDD Red-Green-Refactor chặt chẽ theo từng lát cắt nhỏ: viết test lỗi trước, cài đặt mã đơn giản nhất để pass và tái cấu trúc dưới nền test xanh..
---

# Test-Driven Development (Red-Green-Refactor) Workflow (Quy trình phát triển hướng kiểm thử TDD (Red-Green-Refactor))

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Testing, Debugging & Quality | **Repository:** `vbc-official/tst-tdd-red-green-refactor`
> **VI Summary:** Áp dụng TDD Red-Green-Refactor chặt chẽ theo từng lát cắt nhỏ: viết test lỗi trước, cài đặt mã đơn giản nhất để pass và tái cấu trúc dưới nền test xanh.

## 1. When to Use / Khi nào kích hoạt
- Building new domain rules, algorithms, state machines, or API endpoints with clear requirements.
- Fixing a well-defined bug where writing the failing test first guarantees the fix actually works.
- Keeping design modular and decoupled by forcing code to be testable from the very first line.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Red: Write the smallest possible failing test for the next requirement increment before writing production code.
- Verify the Red test actually fails for the expected reason (not a syntax or import typo).
- Green: Write the minimal production code needed to make the test pass, without premature over-engineering.
- Refactor: Clean up duplication, naming, and structure only while all tests are green, re-running tests after each edit.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Requirement Slice** | Concrete behavior or acceptance criterion to implement next. |
| **Public Interface** | Expected function signature, class method, or endpoint contract. |
| **Test Command** | Fast watch or single-file test runner command (e.g., `vitest run <file>`, `pytest <file>`). |
| **Existing Suite** | Current tests that must remain green throughout the cycle. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Red-First Law: No production behavior is added without a failing test demanding it.
- Minimal-Green Rule: Do not add speculative flags, abstractions, or untested branches during the Green phase.
- Green-Only Refactor Rule: Never refactor while tests are red.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Writing 10 tests upfront before any implementation, losing rapid feedback.
- [!] Skipping the Red run and never noticing the test passes even when the feature is broken.
- [!] Mixing refactoring with adding new behavior in the same unverified edit.

### Verification Checklist
- [ ] Incremental tests written before corresponding implementation code.
- [ ] Verified failing Red state observed prior to each implementation step.
- [ ] Clean, refactored implementation with zero unused code or speculative branches.
- [ ] Full test suite passing after final refactor.
