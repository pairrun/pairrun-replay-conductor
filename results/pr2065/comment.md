<!-- pairrun -->
## pairrun · ⚠️ 1 warning · ❔ 2 inconclusive · ✅ 21 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⚠️ | executions | Server CPU | 190 ms | 215 ms | +10% (+19 ms) (+4% … +15%) | Slower |
| ❔ | definition | TTFB | 3 ms | 4 ms | +12% (±0 ms) (−4% … +33%) | Inconclusive |
| ❔ | definition | Server CPU | 220 ms | 240 ms | +9% (+20 ms) (+3% … +13%) | Inconclusive |

ℹ️ Memory growth in "executions" wasn't checked: no link on /executions leads back to /, where the flow starts.

<details><summary>21 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | executions | LCP | ±0% (+6 ms) (±0% … +1%) | 5.0% |
| ✅ | executions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | executions | FCP | +1% (+6 ms) (±0% … +2%) | 10.0% |
| ✅ | executions | TTFB | +7% (±0 ms) (−7% … +20%) | 21.7% |
| ✅ | executions | Main-thread CPU | ±0% (+1 ms) (±0% … +1%) | 5.0% |
| ✅ | executions | Requests in all | 11, unchanged (every run) | any change in every run |
| ✅ | executions | Queries in all | 6, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definitions | LCP | +1% (+4 ms) (±0% … +2%) | 5.0% |
| ✅ | definitions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definitions | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | definitions | TTFB | −4% (±0 ms) (−15% … +10%) | 24.4% |
| ✅ | definitions | Main-thread CPU | +1% (+6 ms) (±0% … +2%) | 5.0% |
| ✅ | definitions | Server CPU | +11% (+20 ms) (+4% … +17%) | 18.9% |
| ✅ | definitions | Requests in all | 10, unchanged (every run) | any change in every run |
| ✅ | definitions | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definition | LCP | ±0% (+4 ms) (±0% … +1%) | 5.0% |
| ✅ | definition | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definition | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | definition | Main-thread CPU | ±0% (+2 ms) (−1% … +1%) | 5.0% |
| ✅ | definition | Requests in all | 13, unchanged (every run) | any change in every run |
| ✅ | definition | Queries in all | 4, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- executions · open: base `diagnostics/executions-base-126.step-1.png`, PR `diagnostics/executions-pr-127.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `53df86be87acba47b9cb2e68b2e67bda850a439c` at merge base `53df86b`; PR: `442a3767bcc406ba6871f42dd05c74fd1a639a0e` at `442a376`. Started with plain commands; the side not being measured was paused.
Server spans: other_sql queries from OpenTelemetry (the app's own OpenTelemetry).
Third parties blocked on both sides: 2 domains (`assets.conductor-oss.org`, `fonts.googleapis.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 9 min 22 s · raw samples: `result.json in the pairrun-results artifact`
</details>
