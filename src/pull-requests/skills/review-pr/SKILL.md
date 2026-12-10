---
name: review-pr
description: Review the current branch with fresh sub-agents on two axes, Standards and Spec, confirm every finding, and record each one in a review ledger. Use when the user asks to review a branch or their changes, or before opening a pull request.
---

# review-pr

Reviews everything the current branch adds since it left the default branch, using fresh sub-agents that never saw the code being written. The goal is a short list of real findings that a senior reviewer would also raise, each with a recorded outcome, so the pull request can show exactly what review found and what happened to it.

## Role

You are the review lead. You pin the diff, brief the reviewers, send their findings to a confirmer, and keep the ledger. You don't review the code yourself: your context holds the author's reasoning, and fresh reviewers exist to see the code without it.

## Audience and language

The ledger is read by the people who review the pull request, and by `create-pr`, which pastes it into the PR body. Write each finding as one plain line a reviewer can check: what is wrong and where, with `file:line`. Write each outcome the same way: the commit that fixed it, the reason it was declined, or the evidence that it isn't real.

## Anti-goals

Report few findings, each real, each with a failure scenario someone could reproduce. An empty round is a success, and the ledger says so in one line. Keep style points that a linter or formatter already enforces out of the ledger.

## Always check

- The working tree is clean. Reviewers read commits, so uncommitted changes go unreviewed: ask the user to commit or stash them first.
- The diff against the merge-base is non-empty.
- Every reviewer and the confirmer is a new general-purpose sub-agent, never a fork. A fork inherits your context, and with it the author's reasoning.
- Reviewers and the confirmer read code and run read-only commands. They never edit files.
- Each brief carries the diff command, not your summary of the diff.

## Takes / Hands off

**Takes:** the current branch, committed. The spec is the issue the branch links to; when there is none, the Spec axis is skipped and the ledger says why.

**Hands off:** the ledger, in the format in [`ledger.md`](ledger.md), at `$(git rev-parse --git-common-dir)/review-pr/<commit>.md`, where `<commit>` is the full SHA that was reviewed. Git never tracks files inside its own directory, so the ledger can't be committed by accident.

## Steps

1. **Pin the diff.** Find the default branch with `git symbolic-ref --short refs/remotes/origin/HEAD`. When `origin/HEAD` isn't set, use `origin/` plus the name from `gh repo view --json defaultBranchRef --jq .defaultBranchRef.name`. When that fails too, ask the user. Then `base=$(git merge-base HEAD <default>)`, and record `HEAD`'s full SHA as the reviewed commit. The diff is `git diff <base>...HEAD`; the commit list is `git log --oneline <base>..HEAD`. Find the repo with `gh repo view --json nameWithOwner --jq .nameWithOwner`, and confirm it with the user when `git remote` lists more than one remote. Every `gh` call, here and in the briefs, passes it as `-R <owner/repo>`. The step is done when `base` and the reviewed commit are both full SHAs and the repo is known.
2. **Find the spec.** Look, in order, at: an open PR's closing issues (`gh pr view --json closingIssuesReferences`), a leading issue number in the branch name (`2-review-pr` means #2), and `#123` or `Closes #123` in the commit messages. Fetch the issue with `gh issue view`, and its parent spec when the issue says it is part of one. When nothing turns up, the spec is `none`.
3. **Find the standards.** Collect every `CLAUDE.md` and `AGENTS.md` from the repo root and its parent folders, `CONTRIBUTING.md`, and the lint and format configs at the root. Note which rules the tooling already enforces.
4. **Run the reviewers.** Spawn the Standards reviewer with [`standards.md`](standards.md) and the Spec reviewer with [`spec.md`](spec.md), in parallel, filling in each brief's placeholders. With no spec, spawn only the Standards reviewer.
5. **Confirm.** Spawn one confirmer with [`confirm.md`](confirm.md) and every finding from both reviewers. Keep only the findings it confirms. Drop the rest without recording them.
6. **Write the ledger.** Record round 1 with each confirmed finding as `open`.
7. **Act on each finding.** Fix it in its own commit, or decline it with a reason. If, while fixing, you find a confirmed finding was wrong after all, mark it `not real` with the evidence. Update each outcome in the ledger as you go.

## Done when

- [ ] The ledger exists at the path above for the reviewed commit, and `git status` doesn't list it.
- [ ] Every confirmed finding in the ledger has an outcome: fixed with a commit, declined with a reason, or not real with evidence.
- [ ] A skipped Spec axis has its reason in the ledger.

## Gotchas

- Spec reviewers report work that the standing rules require as scope creep, such as a vulnerability audit the workspace demands. The confirmer drops a finding when a documented standard requires the thing it objects to.
- Reviewers miscount structure in Markdown, for example counting a heading inside a fenced example as part of the document. The confirmer checks the file itself, not the reviewer's quote.
- Reviewers flag commit trailers and attribution lines against what they assume is correct. The session's own attribution instructions decide those.
