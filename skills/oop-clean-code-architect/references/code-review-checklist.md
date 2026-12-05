# Code Review Checklist (mandatory self-review, step 6)

Re-read your own change as a skeptical reviewer. Fix what fails; do not just list it. Skip items that do not apply.

## Design
- [ ] Each class/module has one clear responsibility and a name that says so.
- [ ] No God class; constructor dependencies are reasonable (about 5 or fewer).
- [ ] Business logic lives in the domain/application layer, not in controllers, UI, or infrastructure.
- [ ] Dependencies point toward abstractions; concrete infrastructure is injected, not constructed.
- [ ] Every new interface or abstraction sits at a real boundary or has a named reason; no interface-per-class.
- [ ] Inheritance only for true IS-A and LSP holds; otherwise composition.
- [ ] Conditionals on "kind" were replaced by polymorphism where they recur or will clearly grow.
- [ ] No pattern introduced without a problem it solves.

## State and encapsulation
- [ ] Fields private; no public setters on types with invariants.
- [ ] Objects cannot be created in an invalid state.
- [ ] Collections are not exposed as mutable.
- [ ] Related primitives are grouped into value objects where they carry rules.
- [ ] No static classes holding business logic or mutable global state.

## Code quality
- [ ] Methods are short, at one abstraction level, with guard clauses instead of deep nesting.
- [ ] Names reveal intent; no vague `Manager`/`Helper`/`Util` names.
- [ ] No duplicated business rules (DRY) and no speculative code (YAGNI).
- [ ] No magic numbers/strings for domain concepts.
- [ ] Errors are handled deliberately; nothing swallowed; cancellation honored.
- [ ] Comments explain why; no commented-out code.

## Fit with the project
- [ ] Follows existing conventions, structure, and architecture; no unrequested architectural imports.
- [ ] Reuses existing abstractions instead of duplicating them.
- [ ] Diff is focused: no unrelated rewrites.

## Verification
- [ ] Build passes; tests pass; analyzers/linters clean (as available).
- [ ] New behavior has tests, including edge cases and failure paths.
- [ ] Anything not verified is stated plainly in the final report.
