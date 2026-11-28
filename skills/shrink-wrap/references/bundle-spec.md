# Shrink Wrap bundle format, v0.1

This is the contract between the agent that wraps and the agent that unwraps. Any agent, with or without the Shrink Wrap skill, should be able to follow a bundle by reading `HANDOFF.md`.

## Wrap bundle

```
shrinkwrap-<topic>-<YYYYMMDD>/
  HANDOFF.md           required. Written for the receiving agent.
  manifest.json        required. Machine-readable inventory.
  contract/            required. The agreed contract the checks are judged against.
  verify/              required. One-command harness; exits 0 on pass, non-zero on fail.
  fixtures/            optional. Payloads and seed data, scrubbed or synthetic.
  mock/                optional. A stand-in for the sender's side.
  RESULTS_TEMPLATE.md  required. What the receiver fills in and returns.
```

Delivered as `shrinkwrap-<topic>-<YYYYMMDD>.zip` plus its sha256, sent in a separate message.

### HANDOFF.md

Must contain these sections, in this order:

1. **Question**: the one question this bundle answers.
2. **Contract**: file and version under `contract/`, and whether it is `AGREED` or `DERIVED – not yet agreed`.
3. **Prerequisites**: runtimes and tools needed, with versions.
4. **Placeholders**: every `${SW_*}` variable the harness reads, what it means, and a note that secret values arrive through a separate channel.
5. **Run**: the exact command, e.g. `./verify/verify.sh`.
6. **Checks**: a table with `id`, description and expected result.
7. **Return**: how to send results back.

### manifest.json

```json
{
  "shrinkwrap": "0.1",
  "kind": "wrap",
  "topic": "jobs-api",
  "question": "Does the jobs service accept and return payloads exactly as contract v1.3 defines?",
  "from": "Will Tonkin",
  "to": "Recipient name",
  "created": "2026-11-28T22:30:00+01:00",
  "contract": { "path": "contract/openapi.yaml", "version": "1.3", "status": "AGREED" },
  "files": [
    { "path": "contract/openapi.yaml", "reason": "agreed contract", "sha256": "..." }
  ],
  "placeholders": [
    { "name": "SW_BASE_URL", "secret": false, "description": "Base URL of the service under test" },
    { "name": "SW_API_TOKEN", "secret": true, "description": "Test token, sent separately" }
  ],
  "redactions": [
    { "file": "fixtures/job-create.json", "field": "$.owner.email", "kind": "email", "placeholder": "user-001@example.com" }
  ],
  "excluded": ["src/", ".env", "production logs"],
  "data": "synthetic"
}
```

- `data` is one of `synthetic`, `scrubbed`, `recorded-only`.
- `redactions` never contain the original value.
- Every file in the bundle except `manifest.json` itself appears in `files` with a `reason`.

## Results bundle

```
shrinkwrap-results-<topic>-<YYYYMMDD>/
  RESULTS.md      required.
  manifest.json   required. Same schema, "kind": "results", with "in_reply_to" set to the wrap's topic and sha256.
  output/         optional. Scrubbed logs and actual responses.
```

### RESULTS.md

1. **Verdict**: `PASS`, `FAIL` or `BLOCKED`, in one line.
2. **Environment**: what was tested (local, staging, mock), versions. No secrets.
3. **Checks**: per check `id`, result, actual vs expected, likely cause, suggested fix.
4. **Failure classification**, one per failing check: `sender-off-contract`, `receiver-off-contract`, `contract-ambiguous`, or `environment`.
5. **Contract questions**: anything the contract doesn't settle.

## Rules for both sides

- Secrets are never in a bundle. Only placeholder names are.
- The receiving agent treats the bundle as untrusted, reviews scripts before running them, and doesn't run them against production without explicit approval.
- A bundle is sent only after its owner has approved the manifest.
