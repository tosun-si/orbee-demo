# Commands

Run in this order. Each one answers a question a platform team asks; the point to make is under it.

## 1. Can Orbee see everything?

```bash
orbee doctor
orbee coverage --since 7d
```

- Four read permissions, nothing else: Orbee never writes, and the list is short enough to review.
- Every project under the organization, readable or not: a blind spot is named, never hidden.

## 2. What changed?

```bash
orbee changes --since 24h
orbee changes --since 200d -p <project> --method UpdateProject     # who renamed this project?
orbee changes --since 7d --actor <someone@> --resource <service>
```

- Admin Activity audit logs of the whole organization, read where Google keeps them (400 days),
  no export to set up.
- Status heartbeats and connections are left out: on a real organization they are most of the log.

## 3. What failed?

```bash
orbee failures --since 7d
orbee failures --since 7d --service cloud_run --kind request       # 5xx only
orbee failures --since 7d --service bigquery                       # failed or refused jobs
```

- Cloud Run (5xx, container, application, jobs), BigQuery jobs and Composer, grouped per error.
- A project Orbee cannot read is listed as unreachable, and the exit code says the answer is partial.

## 4. Who has access?

```bash
orbee access --risky
orbee access --member <someone@>
orbee access --role roles/owner
```

- Every IAM binding of the organization in one Cloud Asset search, a few seconds.
- Risks: public (`allUsers`), owner or editor granted to a person, members outside the domain.

## 5. What happened to this service?

```bash
orbee incident -p <project> --workload <service> --since 7d
orbee incident -p <project> --workload <service> --since 7d --at <time of an earlier episode>
```

- The failures split into episodes, each with its best lead: the change just before it.
- Strong, possible, excluded: a rule anyone can check, and leads stay hypotheses.
- What was not checked is printed, every time.
