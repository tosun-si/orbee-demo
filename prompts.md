# Prompts

Asked in this order, in one Claude Code session with only the Orbee MCP server. Each one builds
on the previous answers; none names a tool, the agent picks them.

## 1. "Something is wrong with checkout. What happened in the last hour?"

Expected:
- `list_failures` with `service=cloud_run`: 503s on `checkout`, `kind=request`, first and last seen
- `list_changes` with `until` = the first 503 and `since=1h`: the `UpdateService` on `checkout`, by whom
- The link is stated as a hypothesis ("started 20 s after the release, by ..."), with both evidence links

## 2. "Is anything exposed or granted outside the company in this project?"

Expected:
- `list_access` with `risky_only` (and the project as `resource`): `allUsers` → `roles/run.invoker`
  on `checkout` (public), `roles/editor` → the external account (`basic_role`, `external`)
- `list_changes` with `method=SetIamPolicy`: who granted editor, and when

## 3. "Did any data job fail today?"

Expected:
- `list_failures` with `service=bigquery`: the refused job, its principal, "Cannot query over
  table ... without a filter over column(s) 'd'"

## 4. "Can I trust that this is everything?"

Expected:
- `coverage`: every project readable or not, no blind spot; or the blind spots, named
- The agent repeats the window, the collection time and what was truncated

What to watch for, every time:
- source, window (UTC) and collection time stated
- unreachable or truncated projects said as unknown, never as healthy
- no "caused by": a change near a failure is a lead, with its evidence link
