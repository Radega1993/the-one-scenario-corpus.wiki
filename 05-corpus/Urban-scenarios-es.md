## Escenarios Urban (7)

Esta página resume los escenarios de la familia **Urban** y enlaza a la documentación detallada de cada uno (ES). Cubren regímenes DTN complementarios basados en WorkingDayMovement sobre Helsinki: commuting CBD, suburbio disperso, micro-movilidad, punto de congestión, jornada corta, esperas en oficina con cola pesada y alta varianza temporal.

### Índice

| ID | Escenario (página) | Fichero settings | Idea core |
|----|-------------------|------------------|-----------|
| U1 | [U1_CBD_Commuting_HelsinkiMedium](scenarios-es/urban/U1_CBD_Commuting_HelsinkiMedium-es) | `corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiMedium.settings` | Commuting CBD, oficinas concentradas, picos de rush |
| U5 | [U5_SparseSuburb_HelsinkiMedium](scenarios-es/urban/U2_SparseSuburb_HelsinkiMedium-es) | `corpus_v1/01_urban/U2_SparseSuburb_HelsinkiMedium.settings` | Mundo grande, pocos POIs, baja densidad |
| U7 | [U7_MicroMobility_HelsinkiMedium](scenarios-es/urban/U3_MicroMobility_HelsinkiMedium-es) | `corpus_v1/01_urban/U3_MicroMobility_HelsinkiMedium.settings` | Mensajes pequeños, TTL corto, alta densidad |
| U8 | [U8_CongestionHotspot_HelsinkiMedium](scenarios-es/urban/U4_CongestionHotspot_HelsinkiMedium-es) | `corpus_v1/01_urban/U4_CongestionHotspot_HelsinkiMedium.settings` | Rango reducido, clustering de oficinas más denso |
| U9 | [U9_WorkdayShort_HelsinkiMedium](scenarios-es/urban/U5_WorkdayShort_HelsinkiMedium-es) | `corpus_v1/01_urban/U5_WorkdayShort_HelsinkiMedium.settings` | Jornada de 4 h, ventana de actividad comprimida |
| U11 | [U11_OfficeWaitHeavyTail_HelsinkiMedium](scenarios-es/urban/U6_OfficeWaitHeavyTail_HelsinkiMedium-es) | `corpus_v1/01_urban/U6_OfficeWaitHeavyTail_HelsinkiMedium.settings` | Tiempos de espera en oficina con cola pesada |
| U12 | [U12_HighTimeVariance_HelsinkiMedium](scenarios-es/urban/U7_HighTimeVariance_HelsinkiMedium-es) | `corpus_v1/01_urban/U7_HighTimeVariance_HelsinkiMedium.settings` | Alta varianza temporal, picos dispersos |

### Nota sobre IDs y nombres de fichero

Seis ficheros Urban `.settings` usan IDs internos que difieren del prefijo del nombre de fichero:

| Fichero | Scenario.name (interno) |
|---------|-------------------------|
| `U2_SparseSuburb_HelsinkiMedium.settings` | **U5_SparseSuburb_HelsinkiMedium** |
| `U3_MicroMobility_HelsinkiMedium.settings` | **U7_MicroMobility_HelsinkiMedium** |
| `U4_CongestionHotspot_HelsinkiMedium.settings` | **U8_CongestionHotspot_HelsinkiMedium** |
| `U5_WorkdayShort_HelsinkiMedium.settings` | **U9_WorkdayShort_HelsinkiMedium** |
| `U6_OfficeWaitHeavyTail_HelsinkiMedium.settings` | **U11_OfficeWaitHeavyTail_HelsinkiMedium** |
| `U7_HighTimeVariance_HelsinkiMedium.settings` | **U12_HighTimeVariance_HelsinkiMedium** |

`U1_CBD_Commuting_HelsinkiMedium.settings` coincide con su nombre interno. Las páginas anteriores documentan los **nombres internos** usados por el pipeline de análisis (features, correlaciones, clusters, outputs).
