# Skill template

Every skill lives at `src/<plugin>/skills/<name>/SKILL.md` and has the nine sections below, in this order. The first section is the paragraph under the title. The other eight are `##` headings. Someone who has read one skill knows where to find the same thing in every other.

Copy the skeleton, then replace each placeholder line.

```markdown
---
name: <name>
description: <What it does, in a few words>. Use when <first trigger>, or when <second trigger>.
---

# <name>

<What the skill is, in one sentence, and the goal it serves.>

## Role

<Who the agent is while it runs this skill: the expertise it brings and the bar it holds the work to.>

## Audience and language

<Who reads the output, and the voice it's written in.>

## Anti-goals

<The behaviour to aim for, stated positively.> <Then one short ban.>

## Always check

- <A check that applies on every run, whatever the input.>

## Takes / Hands off

**Takes:** <input>, as <format>, from <location>. When it's missing, <run the upstream skill | ask the user>.

**Hands off:** <output>, as <format>, at <location>.

## Steps

1. **<Step name>.** <What the agent does, ending on the condition that tells it the step is done.>

## Done when

- [ ] <A condition the agent can check, covering every item rather than a sample.>

## Gotchas

- <A failure seen in a real run, and what to do instead.>
```

## Why this order

- **What it is** and **Role** come first because they frame how the agent reads everything after.
- **Anti-goals** lead with the target behaviour. A ban on its own puts the banned behaviour in the agent's context, so the ban comes second and stays short.
- **Takes / Hands off** names the format and location of each input and output, so one skill's output is the next skill's input without guesswork.
- **Steps** come after the inputs and outputs are pinned, so each step can name them. Each ends on a condition the agent can check.
- **Done when** is a checklist the agent can verify. A vague finish line ends the work early.
- **Gotchas** come last and grow from real runs, not from guesses.
