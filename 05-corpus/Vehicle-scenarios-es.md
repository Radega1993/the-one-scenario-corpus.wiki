## Escenarios Vehicles (5)

Esta página resume los escenarios de la familia **Vehicles** y enlaza a la documentación detallada de cada uno (ES). Cubren regímenes DTN complementarios basados en movilidad vehicular: taxis (baja/alta densidad), solo buses, y WDM con propiedad de coche (0% vs 100%).

### Índice

| ID | Escenario (página) | Fichero settings | Idea core |
|----|-------------------|------------------|-----------|
| V1 | [V1_TaxiLow_HelsinkiMedium](scenarios-es/vehicles/V1_TaxiLow_HelsinkiMedium-es) | `corpus_v1/03_vehicles/V1_TaxiLow_HelsinkiMedium.settings` | Pocos taxis, relays dispersos |
| V2 | [V2_TaxiHigh_HelsinkiMedium](scenarios-es/vehicles/V2_TaxiHigh_HelsinkiMedium-es) | `corpus_v1/03_vehicles/V2_TaxiHigh_HelsinkiMedium.settings` | Más taxis, relays más densos |
| V3 | [V3_BusOnlyCarriers_HelsinkiMedium](scenarios-es/vehicles/V3_BusOnlyCarriers_HelsinkiMedium-es) | `corpus_v1/03_vehicles/V3_BusOnlyCarriers_HelsinkiMedium.settings` | Solo buses como portadores |
| V6 | [V6_CarOwnership_0_HelsinkiMedium](scenarios-es/vehicles/V4_CarOwnership_0_HelsinkiMedium-es) | `corpus_v1/03_vehicles/V4_CarOwnership_0_HelsinkiMedium.settings` | Cero propiedad de coche, peatones + bus |
| V7 | [V7_CarOwnership_100_HelsinkiMedium](scenarios-es/vehicles/V5_CarOwnership_100_HelsinkiMedium-es) | `corpus_v1/03_vehicles/V5_CarOwnership_100_HelsinkiMedium.settings` | Propiedad total de coche |

### Nota sobre IDs y nombres de fichero

Dos ficheros Vehicle `.settings` usan IDs internos que difieren del prefijo del nombre de fichero:

| Fichero | Scenario.name (interno) |
|---------|-------------------------|
| `V4_CarOwnership_0_HelsinkiMedium.settings` | **V6_CarOwnership_0_HelsinkiMedium** |
| `V5_CarOwnership_100_HelsinkiMedium.settings` | **V7_CarOwnership_100_HelsinkiMedium** |

V1, V2, V3 coinciden con sus nombres internos. Las páginas anteriores documentan los **nombres internos** usados por el pipeline de análisis (features, correlaciones, clusters, outputs).
