# Orbee demo

A reproducible demo of [Orbee](https://github.com/tosun-si/orbee): an AI agent answers questions
about a whole Google Cloud organization (what changed, what failed, who has access) through the
Orbee MCP server, with evidence, and says what it cannot see.

The scenarios stage realistic incidents in one sandbox project of your organization, so the
story is the same every time and nothing real is shown on screen:

| Scenario | What happens | What the agent should find |
|---|---|---|
| [`01-bad-deploy`](scenarios/01-bad-deploy.sh) | `checkout` is released with a bug: 60% of payments time out | 503s on `checkout`, starting seconds after an `UpdateService` change, and who made it |
| [`02-access-drift`](scenarios/02-access-drift.sh) | `roles/editor` granted to an account outside the organization | a binding flagged `basic_role` + `external`, and who granted it, when |
| [`03-broken-bq-job`](scenarios/03-broken-bq-job.sh) | the daily report queries a table without its required partition filter | a refused BigQuery job, with the principal and the exact error |

## Run it

Needs `gcloud`, `bq`, [uv](https://docs.astral.sh/uv/) and Claude Code (or any MCP client).

```bash
cp .env.example .env            # your sandbox project, organization and an external account
set -a; source .env; set +a

scenarios/00-setup.sh           # healthy public checkout service, ~3 minutes (Cloud Build)
scenarios/01-bad-deploy.sh
scenarios/02-access-drift.sh
scenarios/03-broken-bq-job.sh

claude mcp add orbee -e ORBEE_PROJECT="$ORBEE_PROJECT" -e ORBEE_PARENT="$ORBEE_PARENT" -- uvx --from git+https://github.com/tosun-si/orbee.git orbee mcp
claude                          # then ask the questions of prompts.md

scenarios/99-cleanup.sh
```

The person running Orbee needs the Orbee Reader role on the organization (four read
permissions): `orbee doctor` tells what is missing. The scenarios themselves need to deploy to
Cloud Run, grant IAM roles and create a dataset in the sandbox project.

- [prompts.md](prompts.md): the questions, and the tool calls a good answer is built from
- [runbook.md](runbook.md): timings, checks before going on stage, fallbacks

## License

[Apache 2.0](LICENSE)
