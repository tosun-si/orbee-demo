# Runbook

## Before (the day before)

- `orbee doctor` on the organization: every check `ok`
- `scenarios/00-setup.sh`, then all scenarios once, then the four prompts: note the answers
- Save the answers as a fallback: `orbee failures --since 2h -p "$DEMO_PROJECT" -o json > fallback/failures.json`,
  same for `changes` and `access` (the `fallback/` folder is yours, not committed)
- `scenarios/99-cleanup.sh`

## On the day

| When | Do | Check |
|---|---|---|
| T-15 min | `00-setup.sh` | `checkout` answers 200 |
| T-10 min | `01-bad-deploy.sh`, `02-access-drift.sh`, `03-broken-bq-job.sh` | 503s printed, binding granted, job refused |
| T-5 min | `orbee failures -p "$DEMO_PROJECT" --since 30m` | the 503s are listed (logs take ~1 min) |
| T-5 min | `orbee access --risky --resource "$DEMO_PROJECT"` | the editor binding is listed (Cloud Asset takes a few minutes) |
| On stage | the prompts, in order | |
| After | `99-cleanup.sh` | |

## Delays and limits to know

- Cloud Logging: a request is readable within a minute; a change within seconds
- Cloud Asset Inventory: a new binding is searchable after a few minutes, run `02` early
- Cloud Logging read quota: 200 requests per minute per user, on `ORBEE_PROJECT`; Orbee waits
  and retries, so a repeated question can take a minute longer
- Organization policies may block `allUsers` (domain restricted sharing) or external members:
  the agent then finds nothing public or external, which is the right answer, but not the story

## If it fails on stage

- No network: show the fallback JSON and the recording
- The agent is slow: ask the narrower variant ("... in project `$DEMO_PROJECT`, last 30 minutes")
- A tool error: read it aloud, it names the missing permission or the unreadable source; that
  is the answer contract working, not a failure of the demo

Notes with real names, projects or findings go in `runbook.local.md`: it is git-ignored.
