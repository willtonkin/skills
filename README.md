# skills

Agent skills by Will Tonkin. They follow the open [Agent Skills](https://agentskills.io) format, so they work in Claude Code, Codex, Cursor, OpenCode and other agents that read `SKILL.md`.

## Skills

| Skill | What it does |
|---|---|
| [shrink-wrap](skills/shrink-wrap/SKILL.md) | Bundles the minimum, secret-free context another person's agent needs to verify an integration against your work, and unpacks and runs bundles you receive. |

## Install

Any agent, via [skills.sh](https://skills.sh):

```bash
npx skills add willtonkin/skills --skill shrink-wrap
```

Claude Code, as a plugin with updates:

```bash
claude plugin marketplace add willtonkin/skills
claude plugin install willtonkin-skills@willtonkin
```

Or copy `skills/shrink-wrap/` into your agent's skills folder (e.g. `~/.claude/skills/`).

## Shrink Wrap

You've built your side of an agreed contract. The person who depends on it is the only one who can show it works, because they hold the other half. Rather than waiting on them to test by hand, one agent wraps up exactly what the other needs, and the other agent runs it and reports back.

```
 Request (optional)          Wrap                         Unwrap
 "here's what I need"  →  contract + fixtures      →  review scripts, run checks,
                          + verify harness            classify failures,
                          + optional mock             return a results bundle
                          scrubbed, approved, zipped
```

- **Minimum that answers the question.** Every file has a stated reason to be there.
- **Secrets never travel in the bundle.** Values become named placeholders, so payloads stay testable, and every redaction is logged.
- **Nothing leaves without approval.** The owner reviews the manifest before anything is packaged.
- **Received bundles are untrusted.** Scripts are reviewed before they run, and never against production without an explicit OK.
- **The contract is the referee.** Each failure is classed as sender off-contract, receiver off-contract, contract ambiguous, or environment.

The bundle format is specified in [bundle-spec.md](skills/shrink-wrap/references/bundle-spec.md), so the other side can read a bundle even if their agent doesn't have the skill.

### Example

[`examples/`](examples/) has a fictional round trip: a [wrap bundle](examples/shrinkwrap-jobs-api-20261128/HANDOFF.md) for a small jobs API, and the [results bundle](examples/shrinkwrap-results-jobs-api-20261129/RESULTS.md) that comes back with one check failing.

To use it, ask your agent: *"Shrink wrap this for Anna so she can verify her client against my jobs API."* Or, on receipt: *"Unwrap this shrink wrap and run it against staging."*

## License

MIT
