# Paper freeze checklist

**Status:** formal gate in analysis/reports | **Updated:** 2026-05-24

## Purpose

Gate before formal thesis paper writing.

## Canonical checklist (machine-generated)

**Authoritative:** [paper_freeze_checklist.md](../analysis/reports/paper_freeze_checklist.md)  
**CSV:** [paper_freeze_checklist.csv](../analysis/data/paper_freeze_checklist.csv)

Regenerate:

```bash
python3 scenarios/analysis/build_paper_freeze_checklist.py
```

## High-level status (corpus_v2, Epidemic)

- [x] 720 `.settings` + manifest
- [x] Features and diversity frozen ([RESULTADOS_ACTUALES.md](../analysis/reports/RESULTADOS_ACTUALES.md))
- [x] Traffic Profile KPI analysis
- [x] Message window policy document + CSV
- [x] Protocol KPI policy + definitions CSV
- [x] Spatial vs performance report
- [x] Paper figures/tables index ([readiness](../analysis/reports/paper_gate/paper_figures_tables_readiness.md))
- [ ] All main paper figures `lista` (several still `revisar`)
- [ ] Multi-protocol simulation results
- [ ] Optional: message window filter in `output_metrics` code

## Writing readiness (strict)

See recommendation in formal checklist — typically **NOT_READY** for full protocol-comparison Results until multi-protocol runs exist; **Methods + corpus design** may proceed earlier.

## Internal links

[06-Diversity-Validation](06-Diversity-Validation), [11-Message-Analysis-Window](11-Message-Analysis-Window), [12-Benchmark-Protocol-Comparison](12-Benchmark-Protocol-Comparison), [13-Dashboard-and-Reproducibility](13-Dashboard-and-Reproducibility)

## Paper usage

Internal gate before submission claims.
