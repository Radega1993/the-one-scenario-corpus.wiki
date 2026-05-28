[Home](../Home.md)

# 11 — Message analysis window policy

## Purpose
Define which simulation time intervals count for message KPIs (full sim vs TP07 burst vs connectivity-aware windows).

## Related files / reports
- `scenarios/analysis/reports/canonical/message_analysis_window_policy.md`
- `scenarios/analysis/data/message_analysis_window_policy.csv`
- `scenarios/analysis/data/traffic_profile_windows.csv`

## Current status
Canonical policy documented; TP07 uses ~8% generation window — windows must not assume uniform load.

## Related wiki
- [Traffic profiles](../07-traffic-profiles/README.md)
- [Output metrics](../10-output-metrics-and-kpis/README.md)
- [Spatial occupancy](../12-spatial-occupancy-and-useful-simulation-time/README.md)
