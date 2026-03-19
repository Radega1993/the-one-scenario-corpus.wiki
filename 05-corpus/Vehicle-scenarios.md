## Vehicle scenarios (5)

This page summarizes the **Vehicles** family scenarios and links to the full per-scenario documentation pages (EN). These scenarios cover complementary DTN regimes based on vehicular mobility: taxis (low/high density), buses only, and WDM with car ownership (0% vs 100%).

### Index

| ID | Scenario (page) | Settings file | Core idea |
|----|-----------------|---------------|-----------|
| V1 | [V1_TaxiLow_HelsinkiMedium](scenarios-en/vehicles/V1_TaxiLow_HelsinkiMedium) | `corpus_v1/03_vehicles/V1_TaxiLow_HelsinkiMedium.settings` | Few taxis, sparse relays |
| V2 | [V2_TaxiHigh_HelsinkiMedium](scenarios-en/vehicles/V2_TaxiHigh_HelsinkiMedium) | `corpus_v1/03_vehicles/V2_TaxiHigh_HelsinkiMedium.settings` | More taxis, denser relays |
| V3 | [V3_BusOnlyCarriers_HelsinkiMedium](scenarios-en/vehicles/V3_BusOnlyCarriers_HelsinkiMedium) | `corpus_v1/03_vehicles/V3_BusOnlyCarriers_HelsinkiMedium.settings` | Buses only as carriers |
| V6 | [V6_CarOwnership_0_HelsinkiMedium](scenarios-en/vehicles/V4_CarOwnership_0_HelsinkiMedium) | `corpus_v1/03_vehicles/V4_CarOwnership_0_HelsinkiMedium.settings` | Zero car ownership, pedestrians + bus |
| V7 | [V7_CarOwnership_100_HelsinkiMedium](scenarios-en/vehicles/V5_CarOwnership_100_HelsinkiMedium) | `corpus_v1/03_vehicles/V5_CarOwnership_100_HelsinkiMedium.settings` | Full car ownership |

### Note on IDs vs filenames

Two Vehicle `.settings` files use internal scenario IDs that differ from the filename prefix:

| Filename | Scenario.name (internal) |
|----------|--------------------------|
| `V4_CarOwnership_0_HelsinkiMedium.settings` | **V6_CarOwnership_0_HelsinkiMedium** |
| `V5_CarOwnership_100_HelsinkiMedium.settings` | **V7_CarOwnership_100_HelsinkiMedium** |

V1, V2, V3 match their internal names. The pages above document the **internal scenario names** used by the analysis pipeline (features, correlations, clusters, outputs).
