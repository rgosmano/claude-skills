---
name: cross-model-build-audit
description: Claudex workflow - Claude and a second frontier model (GPT via Codex) check each other so no model grades its own homework. Use when the user asks to "use Claudex", "have Codex/GPT check this", "get a second model to review", "plan with Claude and build with Codex", or starts a feature, refactor or app where a wrong plan or a silent bug is costly (trading logic, data pipelines, anything shipping publicly). Skip for one-line fixes.
---

# Cross-model build and audit

Two models, two role swaps: **Claude plans -> other model audits the plan -> other model builds -> Claude audits the build.** Loop each stage until the auditor finds nothing material. The leading word is **adversarial**: the auditor's job is to break the work, not to approve it.

The second model runs through the installed Codex plugin (`codex:rescue` / `codex:codex-cli-runtime`). If Codex is not set up, run `codex:setup` first; if it is unavailable, use a fresh subagent on a different model as the second party and say so.

## Steps

1. **Plan (Claude).** Inspect the repo, then write `PLAN.md` with four sections:
   - `scope` - what changes, what does not, files touched.
   - `plan` - ordered steps, each with its completion criterion; locked requirements.
   - `build` - how each step is proven: tests, commands, expected outputs ("proof checks").
   - `review` - what the independent auditor must verify.
2. **Plan audit (second model).** Send `PLAN.md` plus the relevant code to Codex with: "Audit this plan. List gaps, wrong assumptions, missing edge cases, and steps without a proof check. Rank by severity. Do not rewrite it." Claude revises `PLAN.md`. Repeat until the audit returns no high/medium findings (max 3 rounds; then surface the disagreement to the user).
3. **Build (second model).** Codex implements `PLAN.md` step by step on a git branch, running each proof check. It stops and reports on any failed check it cannot fix.
4. **Build audit (Claude).** Read the full diff against `PLAN.md`: every step done, every proof check run and passing (re-run them yourself), no unplanned changes, no secrets, security checklist items that apply. Write findings to `AUDIT.md`.
5. **Fix loop.** Codex fixes the findings; Claude re-audits only what changed plus the tests. Repeat until `AUDIT.md` has no open high/medium items.
6. **Report** to the user: what was built, the audit rounds (count and what they caught), and any disagreement left open. Commit only to the feature branch; push only when the user asks.

Done when: every proof check in `PLAN.md` passes when Claude re-runs it, and the last audit round has no high/medium findings.

## Best practices

- Give the auditor the plan and the code, never the builder's reasoning; it should judge the artifact cold.
- Proof checks are commands with expected output, not "verify it works".
- Keep `PLAN.md` and `AUDIT.md` in the branch so the reasoning trail survives.
- Record which model did which stage in the report.

## Common mistakes

- Letting the same model plan, build and approve (the thing this workflow exists to prevent).
- Auditor rewriting the plan instead of critiquing it, which hides its objections.
- Endless ping-pong on style; cap rounds and escalate real disagreements to the user.
- Accepting "tests pass" without re-running them.

## Quality checks

- [ ] `PLAN.md` has scope, plan, build (proof checks), review.
- [ ] At least one audit round per stage, with findings recorded.
- [ ] Claude re-ran every proof check on the final branch.
- [ ] Nothing pushed or published without the user's go-ahead.
