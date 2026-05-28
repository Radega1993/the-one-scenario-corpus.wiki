# Traffic Profiles

**Related:** [Home](Home) · [Usage](04-Usage) · [Scenario Families](05-Scenario-Families) · [Maps](02-Maps-and-Map-Generation)

## Purpose

Traffic Profiles (TP01–TP12) separate **mobility** (base scenario) from **message generation pattern**: load, payload size, TTL, origin/destination structure, and temporal shape. Each environmental base in `corpus_v1/` is combined with all twelve profiles.

## Why Traffic Profiles are needed

- A mobility scenario alone does not define routing load: contact opportunities ≠ offered traffic.
- Traffic determines whether a protocol is evaluated under low load, congestion, critical TTL, dissemination, hotspots, bursts, or collapse conditions.
- TPs let you repeat the **same map and mobility** under controlled, comparable message patterns.

## Relationship with base scenarios

```text
base_scenario + traffic_profile = corpus_v1 scenario
```

Naming convention:

```text
{BaseName}__TP{nn}_{Label}.settings
```

Examples (real files under `scenarios/corpus_v1/01_urban/`):

```text
U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
U1_CBD_Commuting_HelsinkiDowntown__TP03_ManySmall.settings
U1_CBD_Commuting_HelsinkiDowntown__TP10_Storm.settings
```

- **45** bases × **12** TPs = **540** environmental settings in `corpus_v1/`.
- `stress_controls/` uses selected bases with TP01 and TP10 only (30 files) — separate from the environmental corpus.

## Traffic profile design principles

1. **Canonical definitions** live in `scenarios/analysis/lib/traffic_profile_generator.py` (`build_events_block`, `profile_ttl_minutes`).
2. **Same TP block** is applied across families; only host count `N` and `Scenario.endTime` vary per base.
3. **TP complements mobility** — interpret results per (base, TP) pair.
4. **TP07** uses a time window (~20–28% of simulation time, ~8% generation fraction); KPI windows must account for bursts.
5. **TP10** and `stress_controls/` are stress tiers, not environmental families.

## Summary table

| TP | Name | Main stressor | Intended question |
|----|------|---------------|-------------------|
| TP01 | Baseline | Moderate random traffic | How does the protocol behave under nominal traffic? |
| TP02 | LowLoad | Sparse traffic | What is the best-case delivery potential under low congestion? |
| TP03 | ManySmall | High frequency, small messages | Can the protocol handle many forwarding opportunities? |
| TP04 | FewLarge | Large payloads | How sensitive is the protocol to transmission time and buffer pressure? |
| TP05 | CriticalTTL | Very short TTL | Can the protocol deliver urgent messages quickly? |
| TP06 | OneToMany | Single/few sources to many destinations | How scalable is dissemination from a concentrated source? |
| TP07 | BurstWindow | Short high-intensity window | How robust is the protocol to temporal bursts? |
| TP08 | HubTarget | Many sources to few popular destinations | How does the protocol behave under sink/hub concentration? |
| TP09 | Bimodal | Mixed small-frequent and large-sporadic traffic | Can the protocol handle heterogeneous load? |
| TP10 | Storm | Aggressive traffic pressure | Where does the protocol collapse? |
| TP11 | ManyToOne | Many sources to one/few sinks | How efficient is collection toward a sink? |
| TP12 | GroupToGroup | Inter-community traffic | Can the protocol bridge weakly connected groups? |

## Parameter ranges observed in corpus_v1

Values below match `scenarios/analysis/lib/traffic_profile_generator.py` and spot-checks on `corpus_v1` (e.g. `01_urban`). `N` = total hosts; `h` = hub upper bound for TP08.

| TP | Events.nrof | interval | size | TTL (min) | hosts | tohosts | time window |
|----|------------:|----------|------|----------:|-------|---------|-------------|
| TP01 | 1 | 60, 120 | 50k, 150k | 7200 | 0, N | — | full simulation |
| TP02 | 1 | 300, 600 | 10k, 100k | 21600 | 0, N | — | full simulation |
| TP03 | 1 | 10, 30 | 1k, 10k | 7200 | 0, N | — | full simulation |
| TP04 | 1 | 180, 300 | 500k, 2M | 14400 | 0, N | — | full simulation |
| TP05 | 1 | 60, 120 | 10k, 100k | 5 (15 for `U4_CongestionHotspot_Manhattan`, `U6_OfficeWaitHeavyTail_HelsinkiDowntown`) | 0, N | — | full simulation |
| TP06 | 1 | 30, 60 | 10k, 100k | 7200 | 0, 1 | 1, N | full simulation |
| TP07 | 1 | 5, 15 | 50k, 150k | 7200 | 0, N | — | 20–28% of `Scenario.endTime` (~8% fraction) |
| TP08 | 1 | 30, 60 | 50k, 150k | 7200 | h, N | 0, h | full simulation |
| TP09 | 2 | 60,120 / 300,600 | 10k,50k / 1M,5M | 7200 | 0, N (both) | — | full simulation |
| TP10 | 1 | 5, 10 | 100k, 500k | 60 | 0, N | — | full simulation |
| TP11 | 1 | 30, 60 | 10k, 100k | 7200 | 1, N | 0, 1 | full simulation |
| TP12 | 1 | 60, 120 | 50k, 150k | 7200 | 0, g1 | g1, g1+g2 | full simulation |

For TP07 with `Scenario.endTime = 43200` s: generation window **8640–12096** s (`traffic_profile_windows.csv`, `traffic_gen_fraction = 0.08`).

## Comparison matrix

| TP | Load | Payload | TTL pressure | Spatial pattern | Temporal pattern | Primary role |
|----|------|---------|--------------|-----------------|------------------|--------------|
| TP01 | Medium | Medium | Normal | Random | Continuous | Baseline |
| TP02 | Low | Low–medium | Low | Random | Continuous | Best-case |
| TP03 | High | Small | Normal | Random | Continuous | Forwarding pressure |
| TP04 | Low | Large | Normal | Random | Continuous | Buffer/transmission |
| TP05 | Medium | Medium | High | Random | Continuous | Urgency |
| TP06 | Medium | Medium | Normal | One-to-many | Continuous | Dissemination |
| TP07 | High | Medium | Normal | Random | Burst | Temporal burst |
| TP08 | Medium | Medium | Normal | Many-to-hub | Continuous | Hotspot |
| TP09 | Mixed | Mixed | Normal | Mixed | Continuous | Heterogeneity |
| TP10 | Very high | Medium–large | Medium/high | Random | Continuous | Collapse/stress |
| TP11 | Medium | Medium | Normal | Many-to-one | Continuous | Collection |
| TP12 | Medium | Medium | Normal | Group-to-group | Continuous | Inter-community |

## Expected methodological role

| Purpose | Recommended TP |
|---------|----------------|
| Baseline comparison | TP01 |
| Low congestion reference | TP02 |
| Forwarding pressure | TP03 |
| Buffer/payload pressure | TP04 |
| Time-critical delivery | TP05 |
| Dissemination | TP06 |
| Burst traffic | TP07 |
| Hub/sink load | TP08 |
| Mixed traffic | TP09 |
| Collapse limit | TP10 |
| Data collection | TP11 |
| Community bridging | TP12 |


## TP01 Baseline

### Configuration intention

Reference load; anchor for cross-TP comparison.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 60, 120 |
| Events size | 50k, 150k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Moderate random traffic.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Mid delivery ratio; latency scales with mobility/connectivity. |
| Drops / relays | Profile-specific |

### Interpretation notes

Use as default comparison point; pair with TP02–TP04 for load/size axes.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP01_Baseline`).


## TP02 LowLoad

### Configuration intention

Sparse generation; long TTL.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 300, 600 |
| Events size | 10k, 100k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 21600 |

### What it isolates

Sparse traffic.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Higher delivery potential; longer latencies than TP05. |
| Drops / relays | Profile-specific |

### Interpretation notes

Best-case congestion reference; not ‘easy routing’ if graph is partitioned.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP02_LowLoad`).


## TP03 ManySmall

### Configuration intention

Many small messages; forwarding overhead.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 10, 30 |
| Events size | 1k, 10k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

High frequency, small messages.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Moderate DR; can be CPU-heavy with Epidemic. |
| Drops / relays | Profile-specific |

### Interpretation notes

Stress control plane and buffer churn.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP03_ManySmall`).


## TP04 FewLarge

### Configuration intention

Few large messages; transmission/buffer stress.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 180, 300 |
| Events size | 500k, 2M |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 14400 |

### What it isolates

Large payloads.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Lower DR; high drop ratio in validation aggregate. |
| Drops / relays | Profile-specific |

### Interpretation notes

Sensitivity to payload size and transfer time.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP04_FewLarge`).


## TP05 CriticalTTL

### Configuration intention

TTL-bound delivery (minutes).

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 60, 120 |
| Events size | 10k, 100k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 5 (15 for U4, U6) |

### What it isolates

Very short TTL.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Very low DR; low mean latency often reflects expiry, not success. |
| Drops / relays | Profile-specific |

### Interpretation notes

Low latency ≠ good routing; read delivery ratio and drops.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP05_CriticalTTL`).


## TP06 OneToMany

### Configuration intention

Fan-out from host 0.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 30, 60 |
| Events size | 10k, 100k |
| Events hosts | 0, 1 |
| Events tohosts | 1, N |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Single source to many destinations.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Replication pressure from concentrated source. |
| Drops / relays | Profile-specific |

### Interpretation notes

Contrast with TP11 (inverse pattern).

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP06_OneToMany`).


## TP07 BurstWindow

### Configuration intention

Non-stationary load; ~8% of sim time (see traffic_profile_windows.csv).

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 5, 15 |
| Events size | 50k, 150k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | 20–28% of Scenario.endTime |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Short high-intensity window.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Higher DR in pilot aggregate; align KPI windows with burst. |
| Drops / relays | Profile-specific |

### Interpretation notes

Use message analysis window policy; not uniform load over sim. Corpus validation: [Message creation time validation figures](#message-creation-time-validation-figures) — histogram spike at normalized time ~0.2–0.3; per-scenario median ~0.24 vs ~0.5 for continuous-load TPs.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP07_BurstWindow`).


## TP08 HubTarget

### Configuration intention

Hot-spot receive load (h ≈ min(10, max(2, N/8))).

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 30, 60 |
| Events size | 50k, 150k |
| Events hosts | h, N |
| Events tohosts | 0, h |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Many sources to hub receivers.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Mid-low DR; elevated drops vs baseline. |
| Drops / relays | Profile-specific |

### Interpretation notes

Hub congestion; h depends on N.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP08_HubTarget`).


## TP09 Bimodal

### Configuration intention

Two Event generators (prefix M and N).

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 2 |
| Events interval | 60–120 / 300–600 |
| Events size | 10k–50k / 1M–5M |
| Events hosts | 0, N (both) |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Mixed small/large generators.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Lower DR; high drops (large messages). |
| Drops / relays | Profile-specific |

### Interpretation notes

Heterogeneous traffic; compare to TP03+TP04 separately.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP09_Bimodal`).


## TP10 Storm

### Configuration intention

Sustained overload; also used in stress_controls with TP01.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 5, 10 |
| Events size | 100k, 500k |
| Events hosts | 0, N |
| Events tohosts | — |
| Time window | full sim |
| Group.msgTtl (minutes) | 60 |

### What it isolates

Aggressive steady load.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Low DR; short latency mean; collapse/limit testing. |
| Drops / relays | Profile-specific |

### Interpretation notes

Treat as stress; document separately from ambient families.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP10_Storm`).


## TP11 ManyToOne

### Configuration intention

Collection toward single sink.

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 30, 60 |
| Events size | 10k, 100k |
| Events hosts | 1, N |
| Events tohosts | 0, 1 |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Many sources to sink host 0.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Relatively higher DR in pilot; moderate drops. |
| Drops / relays | Profile-specific |

### Interpretation notes

Inverse of TP06; sensing/reporting scenarios.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP11_ManyToOne`).


## TP12 GroupToGroup

### Configuration intention

Group1 → Group2 host ranges (from group sizes).

### Main parameters

| Parameter | Expected value / behaviour |
|-----------|----------------------------|
| Events.nrof | 1 |
| Events interval | 60, 120 |
| Events size | 50k, 150k |
| Events hosts | 0, g1 |
| Events tohosts | g1, g1+g2 |
| Time window | full sim |
| Group.msgTtl (minutes) | 7200 |

### What it isolates

Inter-group traffic.

### Expected effect on metrics

| Metric | Expected tendency |
|--------|---------------------|
| Delivery ratio | See validation aggregate; scenario-dependent |
| Latency | Scenario-dependent; low DR valid on partitioned maps. |
| Drops / relays | Profile-specific |

### Interpretation notes

Most informative on social/disaster multi-group bases.

### Paper usage

Include in environmental corpus comparisons where the research question matches this traffic pattern; cite TP label in scenario name (`__TP12_GroupToGroup`).


## Known limitations

- TPs are **synthetic**; they do not model specific real applications.
- TP03 and TP10 can be expensive with Epidemic (many relays/copies).
- TP05 often yields very low delivery by design — not necessarily a protocol bug.
- TP12 on partitioned scenarios may show low delivery as a **valid structural outcome**.
- Do not rank TPs as “better/worse”; each encodes a distinct experimental question.

## Message creation time validation figures

These figures come from `scenarios/analysis/scripts/validation/analyze_message_creation_times.py` on **`corpus_v1`** (see also [Usage](04-Usage)). They show **when** messages are created relative to `Scenario.endTime`, not delivery ratio or latency.

Regenerate after corpus changes:

```bash
python3 scenarios/analysis/scripts/validation/analyze_message_creation_times.py
```

Source files: `scenarios/analysis/figures/message_creation_time_hist_by_tp.png`, `message_creation_time_boxplot_by_tp.png`. Full audit: `scenarios/analysis/reports/validation/message_creation_time_audit.md`.

### Histogram grid — normalized creation time by TP

![Message creation time (normalized) by traffic profile — corpus_v1](../analysis/figures/message_creation_time_hist_by_tp.png)

**Axes:** horizontal = `creation_time / Scenario.endTime` (0 = start, 1 = end); vertical = message count per bin.

**How to read it:**

| Pattern | TPs | Meaning |
|---------|-----|---------|
| **Flat across 0–1** | TP01, TP03, TP05, TP06, TP08, TP09, TP10, TP11, TP12 | Messages are generated at an approximately **constant rate** over the full simulation window (uniform in normalized time). Height of the plateau reflects **load** (e.g. TP10 highest count, TP02/TP04 lowest on this scale). |
| **Single burst** | **TP07** | Almost all messages fall in a narrow band near **0.2–0.3** of simulation time (~20–28% window, ~8% duration in `traffic_profile_windows.csv`). Matches `Events1.time` in settings — **not** full-simulation traffic. |
| **Very sparse** | TP02, TP04 | Low message counts overall (long intervals / few large messages in generator design). |

This plot confirms that TP definitions match their intent: continuous-load profiles vs **TP07 burst-only** generation.

### Boxplot — per-scenario median normalized creation time

![Per-scenario median normalized creation time by TP](../analysis/figures/message_creation_time_boxplot_by_tp.png)

**Axes:** one box per TP; vertical = **median** over scenarios of `(median creation_time) / endTime` for that scenario.

**Reference line (red dashed, ~0.9):** “last 10% of sim” — if medians were above this line, most traffic would be created dangerously late for TTL and routing.

**How to read it:**

| Observation | Interpretation |
|-------------|----------------|
| Medians near **0.5** for TP01–TP06, TP08–TP12 | For continuous-load TPs, the typical scenario’s message creation is **centered mid-simulation**, consistent with uniform generation over time. |
| **TP07 median ~0.24** | Burst window sits in the **first quarter** of normalized time (early segment of the 20–28% window), clearly separated from all other TPs. |
| Narrow boxes | Little spread across the 45 bases per TP — traffic timing is **profile-driven**, not dominated by one family. |
| All medians well below 0.9 | Traffic is not concentrated in the last 10% of simulation time (except the deliberate TP07 burst placement). |

**Implications for analysis:**

- KPI and message-analysis **windows** must use TP-specific policies (especially **TP07**); see `message_analysis_window_policy.md`.
- Do not interpret a low median creation time on TP07 as “early delivery” — it reflects **when messages are injected**, not routing performance.
- TP10’s high histogram count but mid-simulation median is expected: many messages, still spread over the full run.

## Reports and validation files

| Artifact | Path |
|----------|------|
| TP validation report | `scenarios/analysis/reports/validation/tp_validation_report.md` |
| Traffic profile KPI analysis | `scenarios/analysis/reports/canonical/traffic_profile_kpi_analysis.md` |
| Message creation audit | `scenarios/analysis/reports/validation/message_creation_time_audit.md` |
| Message analysis window policy | `scenarios/analysis/reports/canonical/message_analysis_window_policy.md` |
| TP validation summary | `scenarios/analysis/data/tp_validation_summary.csv` |
| TP validation settings | `scenarios/analysis/data/tp_validation_settings.csv` |
| Traffic profile windows | `scenarios/analysis/data/traffic_profile_windows.csv` |
| Message creation summary | `scenarios/analysis/data/message_creation_time_summary.csv` |
| Creation-time histogram | `scenarios/analysis/figures/message_creation_time_hist_by_tp.png` |
| Creation-time boxplot | `scenarios/analysis/figures/message_creation_time_boxplot_by_tp.png` |

Observed global delivery-ratio means (validation pilot, n=60 per TP): see `tp_validation_summary.csv` — e.g. TP05 ≈ 0.03, TP07 ≈ 0.38, TP10 ≈ 0.10. Use as indicative separation, not paper-final aggregates.

## Paper-ready summary

*Traffic Profiles TP01–TP12 apply a fixed menu of message generation patterns on top of each mobility scenario, holding maps and movement models constant while varying load, payload size, TTL, and source–destination structure. This design separates spatial and mobility diversity from traffic diversity, enabling controlled comparison of routing protocols under nominally equivalent contact opportunities but distinct traffic stresses.*

