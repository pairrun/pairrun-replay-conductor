<!-- pairrun -->
## pairrun · ✅ 24 passed

ℹ️ TTFB in "executions" fell with run order on base only (τ −0.49), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "definitions" fell with run order on base only (τ −0.52), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "definition" fell with run order on both sides (τ −0.52 base, −0.60 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "executions" wasn't checked: no link on /executions leads back to /, where the flow starts.

<details><summary>24 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | executions | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | executions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | executions | FCP | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | executions | TTFB | −5% (±0 ms) (−17% … +8%) | 20.8% |
| ✅ | executions | Main-thread CPU | ±0% (+3 ms) (−1% … +2%) | 5.0% |
| ✅ | executions | Server CPU | +1% (+2 ms) (−5% … +9%) | 10.9% |
| ✅ | executions | Requests in all | 11, unchanged (every run) | any change in every run |
| ✅ | executions | Queries in all | 6, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definitions | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | definitions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definitions | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | definitions | TTFB | +1% (±0 ms) (−7% … +8%) | 16.8% |
| ✅ | definitions | Main-thread CPU | ±0% (−2 ms) (−2% … +2%) | 5.0% |
| ✅ | definitions | Server CPU | −4% (−10 ms) (−11% … +3%) | 10.2% |
| ✅ | definitions | Requests in all | 10, unchanged (every run) | any change in every run |
| ✅ | definitions | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definition | LCP | ±0% (−5 ms) (−1% … ±0%) | 5.0% |
| ✅ | definition | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definition | FCP | ±0% (−2 ms) (−1% … +1%) | 10.0% |
| ✅ | definition | TTFB | −2% (±0 ms) (−14% … +7%) | 23.9% |
| ✅ | definition | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | definition | Server CPU | −3% (−10 ms) (−9% … +2%) | 10.0% |
| ✅ | definition | Requests in all | 13, unchanged (every run) | any change in every run |
| ✅ | definition | Queries in all | 4, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `aab2c763cad1c70fb3fd785859dd57b8191f0fdb` at merge base `aab2c76`; PR: `49555fb842a66fb28e3d9a07c5e7c3be328fe6de` at `49555fb`. Started with plain commands; the side not being measured was paused.
Server spans: other_sql queries from OpenTelemetry (the app's own OpenTelemetry).
Third parties blocked on both sides: 2 domains (`assets.conductor-oss.org`, `fonts.googleapis.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 11 min 27 s · raw samples: `result.json in the pairrun-results artifact`
</details>
