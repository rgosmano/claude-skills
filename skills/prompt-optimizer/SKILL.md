---
name: prompt-optimizer
description: Turns a messy idea into a ready-to-run prompt for Claude (Opus, Fable, Sonnet, Haiku) or another model. Use when the user asks to "write a prompt", "improve/optimize this prompt", "make a prompt for Opus/Fable", "turn this into instructions", "prompt for Codex/GPT", or pastes a rough request and wants it sharpened before running it. Not for building a skill (use writing-skills / skill-creator).
---

# Prompt optimizer

Pipeline from a TikTok "9 skills that write your prompt for you": messy idea -> clear goal -> full context -> the right shape for the target model. Each stage below replaces one of those skills; the user already has `grilling`/`grill-me`, `handoff` and `writing-skills`, so call those instead of re-doing their work.

## Steps

1. **Clarify (grill-me stage).** Find the gaps: goal, audience, output format, constraints, what "good" looks like, what is already known. If two or more are unknown and cannot be inferred from the conversation or files, ask them in one batch (AskUserQuestion). Otherwise infer and state the assumptions.
2. **How-to stage.** Break the task into ordered steps the model can follow, each with a completion criterion ("done when ...").
3. **Draft the prompt** with these parts, in this order:
   - *Role/context*: who the model is acting for and the situation, with the concrete facts it needs (paths, data, examples). Put long material in XML-tagged blocks (`<context>`, `<example>`).
   - *Task*: one sentence, front-loaded with the main verb.
   - *Steps*: from stage 2.
   - *Output*: exact format, length, file names, schema.
   - *Quality bar*: the checks the answer must pass.
4. **Tune for the target model.**
   - *Opus 5.5*: give the goal and the bar, fewer micro-steps; ask it to plan, then act; invite it to question the premise.
   - *Fable 5.2*: most capable; long, open-ended, multi-stage work; state the end state and let it choose the route.
   - *Sonnet / Haiku*: more explicit steps, tighter output format, one task per prompt.
   - *Codex / GPT*: concrete file paths, test commands, and an explicit "stop and report" condition.
5. **Anti-AI pass** on any prose the prompt asks the model to write: ask for plain words, specific nouns, varied sentence length, no filler openers or closers.
6. **Hand-off stage.** If the prompt is for a new chat or another agent, include everything it needs to start cold (use `handoff` for long contexts).
7. Return the final prompt in one fenced block, then 2-3 lines on the assumptions made.

Done when: the prompt states goal, context, steps, output format and quality bar, and someone with no access to this chat could run it.

## Best practices

- Positive instructions ("write one-line comments") over prohibitions.
- Examples beat adjectives: one sample of the desired output is worth a paragraph of description.
- Put the most important instruction first and the output spec last.
- Keep one prompt per job; chain prompts for multi-stage work.

## Common mistakes

- Vague goals ("make it better") with no success criterion.
- Missing context the model cannot know (file paths, audience, data).
- Over-constraining Opus/Fable with step-by-step micromanagement.
- Asking several unrelated things in one prompt.

## Quality checks

- [ ] Goal in one sentence.
- [ ] All needed context included or linked.
- [ ] Output format specified.
- [ ] Runs cold, without this conversation.
