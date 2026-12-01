# Runbook

## The day before

- `orbee doctor`: every check `ok`.
- `orbee failures --since 7d --service cloud_run --kind request`: pick the incident to show, one
  with a strong lead in `orbee incident`. Write its project, service and time in `runbook.local.md`.
- Ask the prompts once in a fresh session; note the answers and how long they take.
- `orbee access --risky`: read everything it prints before it can reach a screen.
- Save fallbacks: `orbee incident -p <project> --workload <service> --since 7d -o json > fallback/incident.json`,
  and the same for `failures`, `changes` and `access` (`fallback/` is git-ignored).

## On the day

| When | Do | Check |
|---|---|---|
| T-15 min | `orbee doctor` | every check `ok` (credentials expire) |
| T-10 min | `orbee incident` on the chosen service | the strong lead is still there |
| T-5 min | a new Claude Code session, `/mcp` | `orbee` connected, six tools |
| On stage | commands.md, then prompts.md | |

## Delays and limits

- An organization-wide question over 7 days takes about a minute: say it while it runs.
- Cloud Logging read quota: 200 requests per minute per user, on `ORBEE_PROJECT`. Orbee waits and
  retries; avoid running the commands and the agent at the same time.
- A new IAM binding shows in Cloud Asset after a few minutes.

## If it fails on stage

- No network: show the fallback JSON.
- The agent is slow: ask the narrower prompt 2 on the chosen service.
- A tool error: read it aloud. It names the missing permission or the unreadable source: that is
  the answer contract working.
