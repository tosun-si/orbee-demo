# Prompts

Asked in this order, in one Claude Code session with only the Orbee MCP server. Each one builds
on the previous answers; none names a tool, the agent picks them.

## 1. "Something is wrong with checkout. What happened in the last hour?"

Expected:
- `investigate_incident` on the sandbox project and `checkout`, in one call: the 503 episode, and
  the `UpdateService` on `checkout` as a **strong** lead ("changes checkout, 20 s before the first
  failure"), with who released it
- The lead is stated as a hypothesis, with the evidence link of the change and of a 503
- `access` shows `checkout` is public: a 503 seen by customers, not only by internal callers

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
