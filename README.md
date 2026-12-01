# Orbee demo

A demo guide for [Orbee](https://github.com/tosun-si/orbee): an AI agent answers questions about a
whole Google Cloud organization (what changed, what failed, who has access, what happened to a
service) through the Orbee MCP server, with evidence, and says what it cannot see.

The demo runs on a real organization: no staged incident, the agent works on what actually
happened this week.

| File | What it holds |
|---|---|
| [commands.md](commands.md) | the CLI commands to show, in order, and what to point out |
| [prompts.md](prompts.md) | the questions asked to the agent, the tool calls a good answer uses, what to check |
| [runbook.md](runbook.md) | the checks before going on stage, timings, fallbacks |

## Setup

```bash
uv tool install git+https://github.com/tosun-si/orbee.git
gcloud auth application-default login

export ORBEE_PROJECT=<project Orbee bills its calls to>    # Logging and Cloud Asset APIs enabled
export ORBEE_PARENT=organizations/<organization number>

orbee doctor                                               # every check ok before going further

claude mcp add orbee -s user -e ORBEE_PROJECT="$ORBEE_PROJECT" -e ORBEE_PARENT="$ORBEE_PARENT" -- orbee mcp
```

The person running the demo needs the Orbee Reader role on the organization: four read
permissions, listed by `orbee doctor` with the commands that grant them.

## What not to publish

Everything in this repository uses placeholders. The real names of your projects, services and
people, and what Orbee finds about them, go in `runbook.local.md` (git-ignored). Before showing
`orbee access` on screen, check what it prints: public resources and external members of a real
organization are not for a projector or a recorded talk.

## License

[Apache 2.0](LICENSE)
