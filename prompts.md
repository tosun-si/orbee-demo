# Prompts

Asked in one Claude Code session with the Orbee MCP server. None names a tool: the agent picks them.
Replace the placeholders with what `orbee failures --since 7d` shows on the day.

## 1. "Which public Cloud Run services had 5xx errors this week, and did a change come before them?"

Expected tool calls:
- `list_access` with `member=allUsers`, `role=run.invoker`
- `list_failures` with `service=cloud_run`, `kind=request`
- `investigate_incident` per failing service, reading `episodes[].top_lead`

Measured on a real organization of 84 projects: 12 turns, about 75 seconds.

## 2. "What happened to <service> in <project>?"

Expected:
- `investigate_incident` with the project and the workload, in one call
- The strongest lead with its reason ("changes <service>, 18 s before the first failure"), who made
  the change, and the evidence links of the change and of a failure
- The other episodes of the week, with their own top lead

## 3. "Who can reach it, and who granted that?"

Expected:
- the `access` of the incident, or `list_access` with the service as `resource`
- `list_changes` with `method=SetIamPolicy` on the project: who granted it, and when

## 4. "Did any data job fail today?"

Expected:
- `list_failures` with `service=bigquery`: each failed or refused job, its principal, the exact error

## 5. "Can I trust that this is everything?"

Expected:
- `coverage`: every project readable, or the blind spots named
- the window, the collection time and what was truncated, repeated

## What to check in every answer

- Source, window (UTC) and collection time are stated.
- Unreachable or truncated projects are said as unknown, never as healthy.
- No "caused by": a change near a failure is a lead, with its evidence link and the rule's strength.
- When nothing explains a failure, the agent says what Orbee did not check (other projects, metrics).
