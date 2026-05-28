[Home](../Home.md)

# 07 — Traffic profiles (TP01–TP12)

Canonical traffic definitions live in `scenarios/analysis/lib/traffic_profile_generator.py` (`build_events_block`, `profile_ttl_minutes`, `PROFILE_ORDER`). Each environmental base scenario in `corpus_v1` is expanded with all twelve profiles; filenames follow `BaseName__TPxx_Label.settings`.

## Role in the benchmark

Traffic profiles **complement mobility and map structure**: they control message generation rate, size distribution, destination pattern, TTL, and (for TP07) temporal burst windows. They do not replace scenario families.

## Corpus linkage

| Item | Value |
|------|------:|
| Profiles | 12 (TP01–TP12) |
| Environmental bases | 45 |
| `corpus_v1` files | 45 × 12 = **540** |
| Naming | `…__TP07_BurstWindow.settings` |

## Analysis sources (repo paths)

| Artifact | Path |
|----------|------|
| Generator | `scenarios/analysis/lib/traffic_profile_generator.py` |
| Window policy CSV | `scenarios/analysis/data/traffic_profile_windows.csv` |
| Validation KPIs | `scenarios/analysis/data/tp_validation_summary.csv` |
| Validation report | `scenarios/analysis/reports/validation/tp_validation_report.md` |
| KPI analysis | `scenarios/analysis/reports/canonical/traffic_profile_kpi_analysis.md` |
| Message window policy | `scenarios/analysis/reports/canonical/message_analysis_window_policy.md` |
| Corpus README | `scenarios/corpus_v1/README.md` |

## Summary table (configuration + observed global KPIs)

Observed means from `tp_validation_summary.csv` (pilot subset, **global** view, n=60 scenarios per TP). Use as indicative separation, not paper-final aggregates.

| ID | Name | Events | Interval | Size | Hosts / pattern | TTL (min) | DR mean | Latency mean (s) | Drop mean |
|----|------|--------|----------|------|-----------------|-----------|---------|------------------|-----------|
| TP01 | Baseline | 1 | 60–120 s | 50k–150k | 0,N random | 7200 | 0.293 | 11645 | 9.17 |
| TP02 | LowLoad | 1 | 300–600 s | 10k–100k | 0,N random | 21600 | 0.317 | 12452 | 22.01 |
| TP03 | ManySmall | 1 | 10–30 s | 1k–10k | 0,N random | 7200 | 0.283 | 11875 | 4.59 |
| TP04 | FewLarge | 1 | 180–300 s | 500k–2M | 0,N random | 14400 | 0.210 | 11908 | 80.13 |
| TP05 | CriticalTTL | 1 | 60–120 s | 10k–100k | 0,N random | **5** (15 relaxed bases) | 0.028 | 136 | 2.21 |
| TP06 | OneToMany | 1 | 30–60 s | 10k–100k | host 0 → 1..N | 7200 | 0.299 | 10794 | 18.74 |
| TP07 | BurstWindow | 1 | 5–15 s | 50k–150k | 0,N; **time 20–28% sim** | 7200 | 0.382 | 13979 | 14.36 |
| TP08 | HubTarget | 1 | 30–60 s | 50k–150k | non-hub → hub slice | 7200 | 0.256 | 11901 | 28.05 |
| TP09 | Bimodal | **2** | 60–120 / 300–600 | 10k–50k / 1M–5M | both 0,N | 7200 | 0.235 | 11398 | 69.50 |
| TP10 | Storm | 1 | 5–10 s | 100k–500k | 0,N random | **60** | 0.100 | 1685 | 12.65 |
| TP11 | ManyToOne | 1 | 30–60 s | 10k–100k | 1..N → host 0 | 7200 | 0.319 | 11257 | 5.45 |
| TP12 | GroupToGroup | 1 | 60–120 s | 50k–150k | group A → group B | 7200 | 0.281 | 12326 | 17.36 |

**TP07 burst window:** for `Scenario.endTime = 43200` s, generation runs from 8640–12096 s (~8% of sim time). See `traffic_profile_windows.csv` (`traffic_gen_fraction = 0.08`, note `burst_only`).

---

## Per-profile reference

### TP01 — Baseline

- **Intent:** Reference load and message size for cross-TP comparisons.
- **Configuration:** `Events.nrof = 1`; interval `60, 120`; size `50k, 150k`; `hosts = 0, N`; TTL **7200** min.
- **Isolates:** Default traffic stress vs mobility-only effects.
- **Expected behaviour:** Mid delivery ratio; latency scales with scenario connectivity.
- **Interpretation:** Anchor profile; pair with TP02/TP03/TP04 to read load and size axes.

### TP02 — LowLoad

- **Intent:** Sparse message generation with long TTL.
- **Configuration:** interval `300, 600`; size `10k, 100k`; TTL **21600** min.
- **Isolates:** Low offered load; routing under long-lived messages.
- **Expected behaviour:** Higher DR than TP04/TP10; higher mean latency than TP05.
- **Interpretation:** Do not confuse low load with “easy” routing if partitions dominate.

### TP03 — ManySmall

- **Intent:** High count of small messages.
- **Configuration:** interval `10, 30`; size `1k, 10k`; TTL 7200 min.
- **Isolates:** Buffer churn and small-packet forwarding.
- **Expected behaviour:** Moderate DR; relatively low drop ratio in pilot aggregate.
- **Interpretation:** Sensitive to buffer size in base scenario (see stress family for extremes).

### TP04 — FewLarge

- **Intent:** Few large messages stressing storage and transfer time.
- **Configuration:** interval `180, 300`; size `500k, 2M`; TTL 14400 min.
- **Isolates:** Large-payload delivery and drop under buffer limits.
- **Expected behaviour:** Lower DR; very high drop ratio in pilot aggregate.
- **Interpretation:** Compare with TP03 on same base to separate size vs rate effects.

### TP05 — CriticalTTL

- **Intent:** TTL-bound delivery (minutes-scale).
- **Configuration:** interval `60, 120`; size `10k, 100k`; TTL **5** min ( **15** min for `U4_CongestionHotspot_Manhattan`, `U6_OfficeWaitHeavyTail_HelsinkiDowntown` ).
- **Isolates:** Expiry-dominated performance; latency floor near TTL.
- **Expected behaviour:** Very low DR (~0.03 pilot mean); low mean latency (messages expire quickly).
- **Interpretation:** **Low latency here does not imply good routing** — often indicates TTL expiry. Use delivery ratio and drop semantics together.

### TP06 — OneToMany

- **Intent:** Single sender, many receivers (fan-out).
- **Configuration:** `hosts = 0, 1`; `tohosts = 1, N`; interval `30, 60`; size `10k, 100k`.
- **Isolates:** Asymmetric traffic; hub-less fan-out (contrast TP08/TP11).
- **Expected behaviour:** DR similar to baseline band; drops from replication pressure.
- **Interpretation:** Falls back to random traffic if `N < 2`.

### TP07 — BurstWindow

- **Intent:** Concentrated traffic in a short simulation window.
- **Configuration:** interval `5, 15`; `Events1.time = 20%–28%` of `Scenario.endTime`; full-map hosts.
- **Isolates:** Temporal overload vs steady load (TP01/TP10).
- **Expected behaviour:** Pilot mean DR highest among TPs; analysis windows must respect burst (see section 11).
- **Interpretation:** ~8% of simulation time carries generation; message-analysis windows should not treat whole sim as uniform load.

### TP08 — HubTarget

- **Intent:** Many senders → few hub receivers (exclusive upper host slice).
- **Configuration:** `hosts = h, N`; `tohosts = 0, h` with `h ≈ min(10, max(2, N/8))` (see `hub_exclusive_upper`).
- **Isolates:** Hot-spot receive load; hub congestion.
- **Expected behaviour:** Mid-low DR; elevated drops vs TP01.
- **Interpretation:** Falls back to random if hub slice undefined (tiny N).

### TP09 — Bimodal

- **Intent:** Mix of small frequent and rare huge messages.
- **Configuration:** `Events.nrof = 2` (prefix M and N); dual interval/size generators.
- **Isolates:** Mixed message size classes in one run.
- **Expected behaviour:** Lower DR; high drop ratio (large messages dominate drops).
- **Interpretation:** Compare to TP03+TP04 separately before attributing effects to “bimodal magic.”

### TP10 — Storm

- **Intent:** Aggressive steady overload (stress traffic).
- **Configuration:** interval `5, 10`; size `100k, 500k`; TTL **60** min.
- **Isolates:** Sustained high load; also used in `stress_controls/` with TP01.
- **Expected behaviour:** Low DR; short latency mean (fast drops/expiry).
- **Interpretation:** Treat as **stress**, not ambient family behaviour. Do not benchmark protocols on TP10 alone without environmental anchors.

### TP11 — ManyToOne

- **Intent:** Many senders → single sink (host 0).
- **Configuration:** `hosts = 1, N`; `tohosts = 0, 1`.
- **Isolates:** Inbound congestion at one node (inverse of TP06).
- **Expected behaviour:** Relatively high DR in pilot; moderate drops.
- **Interpretation:** Contrast with TP08 (many-to-hub slice) for destination asymmetry.

### TP12 — GroupToGroup

- **Intent:** Traffic from host group 1 to group 2 (community-directed).
- **Configuration:** `hosts = 0, g1`; `tohosts = g1, g1+g2` using inferred `Group1`/`Group2` sizes.
- **Isolates:** Inter-group vs intra-group routing (esp. social/partitioned bases).
- **Expected behaviour:** DR near baseline band; scenario-dependent (partitions hurt).
- **Interpretation:** Most informative on **partitioned or multi-community** bases (e.g. disaster/social); weak effect on single-group urban commute.

---

## Methodological rules

1. **TP complements mobility** — interpret protocol rankings per (base, TP) pair, not TP alone.
2. **TP10 and `stress_controls/`** — document separately from environmental corpus; use for sensitivity, not as a seventh “environmental” family.
3. **TP05** — low latency ≠ good performance; check delivery ratio and TTL expiry.
4. **TP07** — align KPI windows with burst fraction (`traffic_profile_windows.csv`).
5. **TP12** — prioritize partitioned / multi-group scenarios for interpretation.

## Stress vs environmental traffic

The wiki **stress/control family** (`07_stress_controls`, map `ControlCompactGrid`) is not an environmental family. Overload also appears via **TP10** and extreme TTL/buffer bases in `stress_controls/`. Environmental diversity remains in `corpus_v1` only.

## Related wiki

- [Scenario families](../06-scenario-families/README.md)
- [Message analysis window policy](../11-message-analysis-window-policy/README.md)
- [Output metrics](../10-output-metrics-and-kpis/README.md)
- [Running simulations](../08-running-simulations/README.md)
