[Home](../Home.md)

# 04 — Repository structure

## Purpose

Orient readers to top-level layout and distinguish simulation output from analysis artifacts.

## Top-level tree (benchmark-relevant)

```text
the-one/
├── one.sh                    # Wrapper to run The ONE
├── reports/                  # The ONE simulation reports (*Report.txt)
├── data/                     # Simulator map/WKT inputs
└── scenarios/
    ├── base_scenarios/       # 45 base .settings (no TP)
    ├── corpus_v1/            # 540 environmental (base × TP01–TP12)
    ├── stress_controls/      # 30 stress/control (TP01 + TP10)
    ├── analysis/             # Pipeline scripts, data/, figures/, reports/
    └── .wiki-clone/          # This wiki
```

## Two different `reports/` paths

| Path | Contents |
|------|----------|
| `reports/` (repo root) | Raw The ONE outputs per run (`*_MessageStatsReport.txt`, connectivity, etc.) |
| `scenarios/analysis/reports/` | Derived MD/TXT/CSV from validation and paper scripts |

Do not confuse them when following [Running simulations](../08-running-simulations/README.md).

## Key entry points

- Run one scenario: `./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings`
- Batch corpus: `python3 scenarios/analysis/run_all_scenarios.py`
- Analysis phases: `python3 scenarios/analysis/run_analysis.py --phase …`

## Related wiki

- [Installation](../03-installation/README.md)
- [Running simulations](../08-running-simulations/README.md)
- [Figures & tables](../14-figures-and-tables/README.md)
