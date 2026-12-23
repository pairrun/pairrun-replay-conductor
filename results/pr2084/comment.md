<!-- pairrun -->
## pairrun · ❔ 2 inconclusive · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | executions | Server CPU | 125 ms | 130 ms | +6% (+7 ms) (−5% … +14%) | Inconclusive |
| ❔ | definitions | TTFB | 3 ms | 3 ms | +2% (±0 ms) (−2% … +13%) | Inconclusive |

ℹ️ TTFB in "executions" fell with run order on PR only (τ −0.52), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Environment drift: TTFB in "definitions" fell with run order on both sides (τ −0.57 base, −0.76 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

ℹ️ Memory growth in "executions" wasn't checked: no link on /executions leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | executions | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | executions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | executions | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | executions | TTFB | −7% (±0 ms) (−18% … +4%) | 18.1% |
| ✅ | executions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | executions | Requests in all | 11, unchanged (every run) | any change in every run |
| ✅ | executions | Queries in all | 6, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definitions | LCP | ±0% (+2 ms) (−1% … +2%) | 5.0% |
| ✅ | definitions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definitions | FCP | ±0% (+2 ms) (−1% … +2%) | 10.0% |
| ✅ | definitions | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | definitions | Server CPU | −1% (−1 ms) (−9% … +10%) | 14.1% |
| ✅ | definitions | Requests in all | 10, unchanged (every run) | any change in every run |
| ✅ | definitions | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definition | LCP | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | definition | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definition | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | definition | TTFB | +5% (±0 ms) (−5% … +15%) | 17.6% |
| ✅ | definition | Main-thread CPU | ±0% (−2 ms) (−1% … +1%) | 5.0% |
| ✅ | definition | Server CPU | −6% (−10 ms) (−10% … −3%) | 10.0% |
| ✅ | definition | Requests in all | 13, unchanged (every run) | any change in every run |
| ✅ | definition | Queries in all | 4, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `3e3b4d7392f0626d3d6543aeb32ae9d8d5bd263d` at merge base `3e3b4d7`; PR: `8755d22ee545c4aa2211f0bf7e914e85595b70cf` at `8755d22`. Started with plain commands; the side not being measured was paused.
Server spans: other_sql queries from OpenTelemetry (the app's own OpenTelemetry).
Third parties blocked on both sides: 2 domains (`assets.conductor-oss.org`, `fonts.googleapis.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 59 s · raw samples: `result.json in the pairrun-results artifact`
</details>
