# Resumen de resultados

**Español** | [English](Results-overview)

---

Resumen de resultados actuales del análisis para **corpus_v1** y estado de correcciones de escenarios.  
Fuente de referencia: [`analysis/reports/RESULTADOS_ACTUALES.md`](../../analysis/reports/RESULTADOS_ACTUALES.md).

---

## Espacio de features

| Concepto | Valor |
|----------|-------|
| Escenarios (n) | 60 |
| Features core (referencia de diversidad) | 24 |
| Features extendidas (exploración) | 46 |
| Normalización | Z-score por feature (NaN -> 0 tras z-score) |

---

## Resultados de correlación

### Core 24 (referencia de diversidad)

| Métrica | Valor |
|---------|-------|
| max \|r\| | 0.9712 |
| media \|r\| | 0.2166 |
| Total de pares | 1770 |
| Pares con \|r\| >= 0.7 | 93 (5.3%) |
| Pares con \|r\| < 0.7 | 94.7% |
| Distancia coseno (mínima) | 0.0289 |
| Silhouette (Ward k=7) | 0.3174 |

Fuente: `analysis/reports/correlation_core24_report.txt`.

### Espacio completo de 46 features

| Métrica | Valor |
|---------|-------|
| max \|r\| | 0.9364 |
| media \|r\| | 0.1993 |
| Total de pares | 1770 |
| Pares con \|r\| >= 0.7 | 57 (3.2%) |
| Pares con \|r\| < 0.7 | 96.8% |
| Distancia coseno (mínima) | 0.0585 |
| Silhouette (Ward k=7) | 0.2924 |
| Criterio (>=95% con \|r\| < 0.7) | Cumplido |

Fuente: `analysis/reports/correlation_report.txt`.

---

## Ablación (17 vs 24 vs 46)

| Conjunto | max \|r\| | media \|r\| | pares >= 0.7 | silhouette |
|----------|-----------|-------------|---------------|------------|
| reduced_17 | 0.9800 | 0.2384 | 97 (5.5%) | 0.2727 |
| core_24 | 0.9712 | 0.2166 | 93 (5.3%) | 0.3174 |
| full_46 | 0.9364 | 0.1993 | 57 (3.2%) | 0.2924 |

Fuente: `analysis/reports/ablation_report.txt`.

---

## Estado de correcciones (map bounds)

Se corrigió el error `Map node ... out of world bounds` ajustando `MovementModel.worldSize` en escenarios basados en mapa:

- `V1_TaxiLow_HelsinkiMedium` -> `8400, 7504`
- `V2_TaxiHigh_HelsinkiMedium` -> `8400, 7504`
- `V3_BusOnlyCarriers_HelsinkiMedium` -> `8400, 7504`
- `V4_CarOwnership_0_HelsinkiMedium` -> `8400, 7504`
- `R4_ParkRangers_HelsinkiMedium` -> `8400, 7504`
- `D5_UAVMule_FastRoute_HelsinkiMedium` -> `8400, 7504`

La última validación completa reportada por el usuario quedó en **56/60 OK, 4 con fallo** antes del ajuste final de `V1`, `V2`, `V4` y `R4`. Ejecutar de nuevo la simulación completa para confirmar **60/60 OK**.

---

## Ver también

- [Metodología](Methodology-es)
- [Figuras](Figures-es)
- [Visión del corpus](Corpus-overview-es)
