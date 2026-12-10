# Review ledger format

The ledger lives at `$(git rev-parse --git-common-dir)/review-pr/<commit>.md`, where `<commit>` is the full SHA of the commit the latest round reviewed. Everything after the front matter is pasted as-is under a pull request's `## Review` heading.

```markdown
---
commit: <full SHA reviewed>
base: <full SHA of the merge-base>
spec: "<#number, or none: reason>"
---

**Round 1** (Standards and Spec, fresh agents, <short SHA>)

| Finding | Outcome |
| --- | --- |
| <`file:line`: what is wrong, in one line> | <outcome> |
```

## Outcomes

| Outcome | Meaning |
| --- | --- |
| `open` | Confirmed and not acted on yet |
| `Fixed in <short SHA>` | The commit that fixes it |
| `Declined: <reason>` | Left as it is, and why |
| `Not real: <evidence>` | Confirmed, then shown wrong while fixing it |

## Rules

- Quote the `spec` value: `spec: "#2"` or `spec: "none: no linked issue"`. Unquoted, YAML reads `#2` as a comment.
- Record only the findings the confirmer kept.
- With no spec, the round's heading says `(Standards only, fresh agent, <short SHA>)`.
- A round with no confirmed findings replaces the table with one line: `No findings.`
- A ledger with any `open` outcome isn't finished.
