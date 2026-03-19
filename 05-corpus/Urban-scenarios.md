## Urban scenarios (7)

This page summarizes the **Urban** family scenarios and links to the full per-scenario documentation pages (EN). These scenarios cover complementary DTN regimes based on WorkingDayMovement over Helsinki: CBD commuting, sparse suburb, micro-mobility, congestion hotspot, short workday, heavy-tailed office waits, and high time variance.

### Index

| ID | Scenario (page) | Settings file | Core idea |
|----|-----------------|---------------|-----------|
| U1 | [U1_CBD_Commuting_HelsinkiMedium](scenarios-en/urban/U1_CBD_Commuting_HelsinkiMedium) | `corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiMedium.settings` | CBD commuting, concentrated offices, rush peaks |
| U5 | [U5_SparseSuburb_HelsinkiMedium](scenarios-en/urban/U2_SparseSuburb_HelsinkiMedium) | `corpus_v1/01_urban/U2_SparseSuburb_HelsinkiMedium.settings` | Large world, few POIs, low density |
| U7 | [U7_MicroMobility_HelsinkiMedium](scenarios-en/urban/U3_MicroMobility_HelsinkiMedium) | `corpus_v1/01_urban/U3_MicroMobility_HelsinkiMedium.settings` | Small messages, short TTL, high density |
| U8 | [U8_CongestionHotspot_HelsinkiMedium](scenarios-en/urban/U4_CongestionHotspot_HelsinkiMedium) | `corpus_v1/01_urban/U4_CongestionHotspot_HelsinkiMedium.settings` | Reduced range, denser office clustering |
| U9 | [U9_WorkdayShort_HelsinkiMedium](scenarios-en/urban/U5_WorkdayShort_HelsinkiMedium) | `corpus_v1/01_urban/U5_WorkdayShort_HelsinkiMedium.settings` | 4-hour workday, compressed activity window |
| U11 | [U11_OfficeWaitHeavyTail_HelsinkiMedium](scenarios-en/urban/U6_OfficeWaitHeavyTail_HelsinkiMedium) | `corpus_v1/01_urban/U6_OfficeWaitHeavyTail_HelsinkiMedium.settings` | Heavy-tailed office wait times |
| U12 | [U12_HighTimeVariance_HelsinkiMedium](scenarios-en/urban/U7_HighTimeVariance_HelsinkiMedium) | `corpus_v1/01_urban/U7_HighTimeVariance_HelsinkiMedium.settings` | High time variance, spread peaks |

### Note on IDs vs filenames

Six Urban `.settings` files use internal scenario IDs that differ from the filename prefix:

| Filename | Scenario.name (internal) |
|----------|--------------------------|
| `U2_SparseSuburb_HelsinkiMedium.settings` | **U5_SparseSuburb_HelsinkiMedium** |
| `U3_MicroMobility_HelsinkiMedium.settings` | **U7_MicroMobility_HelsinkiMedium** |
| `U4_CongestionHotspot_HelsinkiMedium.settings` | **U8_CongestionHotspot_HelsinkiMedium** |
| `U5_WorkdayShort_HelsinkiMedium.settings` | **U9_WorkdayShort_HelsinkiMedium** |
| `U6_OfficeWaitHeavyTail_HelsinkiMedium.settings` | **U11_OfficeWaitHeavyTail_HelsinkiMedium** |
| `U7_HighTimeVariance_HelsinkiMedium.settings` | **U12_HighTimeVariance_HelsinkiMedium** |

`U1_CBD_Commuting_HelsinkiMedium.settings` matches its internal name. The pages above document the **internal scenario names** used by the analysis pipeline (features, correlations, clusters, outputs).
