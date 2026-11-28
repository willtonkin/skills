# Shrink Wrap: jobs-api

> Example bundle. The service, people and data are fictional.

## Question
Does the jobs service accept a `POST /jobs` request and respond exactly as contract v1.3 defines, including the duplicate-key 409?

## Contract
`contract/openapi.yaml`, version 1.3, **AGREED**.

## Prerequisites
bash, curl 7.7+, jq 1.6+.

## Placeholders
| Name | Secret | Meaning |
|---|---|---|
| `SW_BASE_URL` | no | Base URL of the jobs service you're testing (local or staging) |
| `SW_API_TOKEN` | yes | Test token. Sent to you separately, never in this bundle |

## Run
```bash
export SW_BASE_URL=... SW_API_TOKEN=...
./verify/verify.sh
```

## Checks
| id | Description | Expected |
|---|---|---|
| C1 | Create a job with the fixture payload | 201 |
| C2 | Response has an `id` | true |
| C3 | New job status | `queued` |
| C4 | `type` echoed back | `render` |
| C5 | Same `idempotencyKey` again | 409 |

## Return
Fill in `RESULTS_TEMPLATE.md` as `RESULTS.md`, wrap it as a results bundle (scrubbed), and send it back with its sha256.
