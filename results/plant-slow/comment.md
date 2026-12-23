<!-- pairrun -->
## pairrun · ⛔ 1 regression · ⚠️ 1 warning · ✅ 22 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | definition | LCP | 728 ms | 1,226 ms | +68% (+495 ms) (+67% … +69%) | Regression |
| ⚠️ | definition | Server CPU | 190 ms | 225 ms | +20% (+38 ms) (+14% … +26%) | Slower |

📍 **definition** · LCP +68% (+495 ms) (+67% … +69%), Server CPU → `rest/src/main/java/com/netflix/conductor/rest/controllers/MetadataResource.java:90` *(in your diff)*

🖼️ **definition:** LCP element `div#viewport-container` · `/diagramDotBg.svg` (base: `div#viewport-container` · `/diagramDotBg.svg`)

🐢 **definition** · slower on the server: `GET /api/metadata/workflow/{name}` (`MetadataResource.get`, `rest/src/main/java/com/netflix/conductor/rest/controllers/MetadataResource.java:90`) 2 ms → 512 ms

ℹ️ TTFB in "definitions" fell with run order on PR only (τ −0.53), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ Memory growth in "executions" wasn't checked: no link on /executions leads back to /, where the flow starts.

<details><summary>22 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | executions | LCP | ±0% (+1 ms) (±0% … ±0%) | 5.0% |
| ✅ | executions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | executions | FCP | ±0% (−2 ms) (−1% … ±0%) | 10.0% |
| ✅ | executions | TTFB | −4% (±0 ms) (−14% … +4%) | 17.7% |
| ✅ | executions | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | executions | Server CPU | −5% (−9 ms) (−14% … +2%) | 19.3% |
| ✅ | executions | Requests in all | 11, unchanged (every run) | any change in every run |
| ✅ | executions | Queries in all | 6, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definitions | LCP | +1% (+4 ms) (±0% … +2%) | 5.0% |
| ✅ | definitions | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | definitions | FCP | +1% (+4 ms) (±0% … +2%) | 10.0% |
| ✅ | definitions | TTFB | +5% (±0 ms) (−2% … +12%) | 12.8% |
| ✅ | definitions | Main-thread CPU | −1% (−6 ms) (−2% … ±0%) | 5.0% |
| ✅ | definitions | Server CPU | +4% (+6 ms) (−3% … +13%) | 15.5% |
| ✅ | definitions | Requests in all | 10, unchanged (every run) | any change in every run |
| ✅ | definitions | Queries in all | 2, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | definition | CLS | +0.001 (+0.001 … +0.001) | 0.020 |
| ✅ | definition | FCP | −1% (−4 ms) (−1% … ±0%) | 10.0% |
| ✅ | definition | TTFB | +1% (±0 ms) (−7% … +10%) | 11.9% |
| ✅ | definition | Main-thread CPU | +4% (+29 ms) (+3% … +5%) | 5.0% |
| ✅ | definition | Requests in all | 13, unchanged (every run) | any change in every run |
| ✅ | definition | Queries in all | 4, unchanged (every run) | +5 queries or +20% in a step, in every run |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- definition · open: base `diagnostics/definition-base-134.step-1.png`, PR `diagnostics/definition-pr-135.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6975P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `c9d1bc6b60d70a50d7d49a2e618cd0c631191691` at merge base `c9d1bc6`; PR: `72f43bc8ff94dd7086c4e7df76421bf76001bbe3` at `72f43bc`. Started with plain commands; the side not being measured was paused.
Server spans: other_sql queries from OpenTelemetry (the app's own OpenTelemetry).
Third parties blocked on both sides: 2 domains (`assets.conductor-oss.org`, `fonts.googleapis.com`).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above (and from Postgres's statement log for a Postgres database); a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 8 min 35 s · raw samples: `result.json in the pairrun-results artifact`
</details>
