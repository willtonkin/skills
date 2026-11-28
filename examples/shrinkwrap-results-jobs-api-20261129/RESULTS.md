# Results: jobs-api

> Example results bundle. Fictional.

## Verdict
FAIL (4 of 5 checks pass)

## Environment
Staging, jobs service build 2026.11.29-1, run 2026-11-29 10:14 CET.

## Checks
| id | Result | Actual | Expected | Likely cause | Suggested fix |
|---|---|---|---|---|---|
| C1 | PASS | 201 | 201 | | |
| C2 | PASS | true | true | | |
| C3 | FAIL | `pending` | `queued` | Service uses an older status enum | Rename `pending` to `queued`, or agree v1.4 |
| C4 | PASS | render | render | | |
| C5 | PASS | 409 | 409 | | |

## Failure classification
- C3: receiver-off-contract

## Contract questions
- Should a 409 include the existing job in its body? v1.3 doesn't say.
