# Clarivance One (Flutter)

## Lean task protocol
1. Read `docs/ai/IMPLEMENTATION_PLAN.md` §1, §2, §4 and §7. For a redesign task, then open `docs/ai/SCREENS.md`.
2. The job: make each **present page** match its PNGs in `docs/ai/mockups/` exactly. One PNG = one state of a page; the state is in the file name. Change the UI in the page that exists; keep its controller, route and API calls.
3. "Next" or "continue" means: the first page in `SCREENS.md` with an unticked state, with all its states.
4. At the end: tick `SCREENS.md`, write the task doc in `docs/ai/tasks/`, update the tracker row in §7. There is no `WORK_REPORT.md` here.

## Rules
- Don't undo the user's own edits, even when they differ from a mockup.
- Don't touch `lib/core/api/call.api.dart` unless asked.
- Colours, text styles and sizes come from `lib/core/theme/` through `context.appColors` and `context.textStyles`. Icons: `Symbols.*_rounded`.
- Misspelled API fields and routes stay as they are.
