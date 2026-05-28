[Home](../Home.md)

# 02 — Benchmark methodology

## Purpose

Describe the experimental layers and fairness rules used across the corpus.

## Layers (bottom → top)

1. **Map** — fixed WKT per family ([Maps](../05-maps-and-map-generation/README.md)).
2. **Base scenario** — mobility, groups, buffers (`base_scenarios/`, 45 files).
3. **Traffic profile (TP)** — `MessageEventGenerator` block + `Group.msgTtl` ([Traffic profiles](../07-traffic-profiles/README.md)).
4. **Protocol overlay** — router type (Epidemic, Prophet, Spray-and-Wait, MaxProp) via `--extra-settings`.
5. **Report overlays** — routing contact, spatial occupancy, created messages ([Running simulations](../08-running-simulations/README.md)).
6. **Post-simulation analysis** — features, correlation, KPIs, figures (`scenarios/analysis/`).

## Synthetic vs trace-driven

All scenarios are **synthetic**. OSM-derived maps (e.g. Helsinki downtown) provide geographic structure; mobility models and traffic are parameterized, not imported from mobility traces.

## Families

**Six environmental families + one stress/control family** (`07_stress_controls`). Wiki section 06 documents roles, maps, and paper notes per family.

## Experimental fairness

When comparing protocols, hold constant:

- Same `.settings` path (base + TP),
- Same `--extra-settings` stack except the router overlay,
- Same message analysis window policy ([section 11](../11-message-analysis-window-policy/README.md)).

## Related wiki

- [Maps](../05-maps-and-map-generation/README.md)
- [Scenario families](../06-scenario-families/README.md)
- [Traffic profiles](../07-traffic-profiles/README.md)
- [Protocol benchmarking](../09-protocol-benchmarking/README.md)
