[Home](../Home.md)

# 16 — Known limitations

## Purpose
Explicit caveats for readers and reviewers.

## Limitations

- **Synthetic mobility and traffic** — results do not validate against real traces.
- **Fixed maps** — seven primary WKT maps; not continuous OSM updates.
- **POI / group semantics** — simplified host groups; TP12 depends on group inference.
- **Spatial occupancy ≠ connectivity** — busy areas may still partition routes.
- **Simulation timeouts** — default 2 h per scenario; killed runs yield empty reports.
- **Stress tier** — TP10 and `stress_controls` measure overload sensitivity, not ambient OppNet conditions.

## Related wiki
- [Research scope](../01-research-goal-and-scope/README.md)
- [Traffic profiles](../07-traffic-profiles/README.md)
