<!-- pairrun -->
## pairrun (quick) · ✅ 6 passed

**Quick mode: counts only, timing not measured.** Requests, errors and database queries were counted; page speed needs a full run.

<details><summary>6 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | executions | Requests in all | 11, unchanged (every run) | any change in every run |
| ✅ | executions | Queries in all | 6, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definitions | Requests in all | 10, unchanged (every run) | any change in every run |
| ✅ | definitions | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definition | Requests in all | 13, unchanged (every run) | any change in every run |
| ✅ | definition | Queries in all | 4, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

3 runs per side, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `c9d1bc6b60d70a50d7d49a2e618cd0c631191691` at merge base `c9d1bc6`; PR: `c9d1bc6b60d70a50d7d49a2e618cd0c631191691` at `c9d1bc6`. Started with plain commands; the side not being measured was paused.
Server spans: other_sql queries from OpenTelemetry (the app's own OpenTelemetry).
Third parties blocked on both sides: 2 domains (`assets.conductor-oss.org`, `fonts.googleapis.com`).
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 4 min 31 s · raw samples: `result.json in the pairrun-results artifact`
</details>
