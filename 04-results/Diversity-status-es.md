# Estado de diversidad

**Español** | [English](Diversity-status)

---

Estado actual de los **criterios de diversidad** y acciones realizadas para reducir la correlación entre escenarios.

---

## Criterios (recordatorio)

- **|r| < 0,7** en ≥95 % de pares (Pearson sobre vectores de features).
- **Distancia coseno mínima > 0,05** (no pares casi idénticos).
- **Silhouette > 0,3** (Ward k=7).

---

## Estado actual (46 features completos)

| Criterio | Estado |
|----------|--------|
| Pares con \|r\| < 0,7 | **96,2 %** (objetivo ≥95 %) ✓ |
| Pares con \|r\| ≥ 0,7 | 92 (3,8 %) |
| Distancia coseno mínima | **0,0402** (3 pares &lt; 0,05) |
| Silhouette (k=7) | **0,333** (objetivo > 0,3) ✓ |

**Ablación (17 vs 24 vs 46):** El core 24 da la mejor Silhouette (0,41); el conjunto completo de 46 da menos pares con |r| alto (3,8 %). Ver `analysis/reports/ablation_report.txt` y `data/ablation_metrics.csv`.

---

## Pares demasiado correlacionados

Hay **92 pares** con |r| ≥ 0,7. Ejemplos (lista completa en `analysis/reports/correlation_report.txt`):

- T1_ManySmallMsgs ↔ T9_BufferStress (r ≈ 0,96)
- R5_MountainRescue ↔ D6_ShortTtlCritical (r ≈ 0,95)
- S3_PeriodicMeetings ↔ T5_VeryLongTtl_6to24h (r ≈ 0,96)
- … y 89 más.

---

## Escenarios a diversificar / decisiones tomadas

- La lista de escenarios que aparecen en pares con |r| alto o en clusters densos está en **`analysis/reports/scenarios_to_diversify.txt`**.
- **Diversificación** = modificar los `.settings` (speed, waitTime, transmitRange, workDayLength, TTL, buffer, nrOfOffices, nrOfMeetingSpots, etc.) para alejar el escenario en el espacio de features.
- Se añadieron **escenarios radicales** (R9–R12, T11–T15, D9, etc.) para aumentar la diversidad; se han aplicado clustering y diversificación por pares en pasos previos (ver [ROADMAP](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/ROADMAP.md)).

*(Actualizar esta sección cuando se completen nuevos pasos de diversificación.)*

---

## Ver también

- [Resumen de resultados](Results-overview-es) — Números completos de correlación y distancia  
- [Metodología](Methodology-es) — Criterios de diversidad  
- [Visión del corpus](Corpus-overview-es) — Familias y diseño  
