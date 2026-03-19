# Metodología

**Español** | [English](Methodology)

---

Esta sección describe cómo se **diseña** y **evalúa** el corpus: diseño de escenarios, extracción de features, normalización, correlación, métricas de distancia, clustering, análisis basado en outputs y criterios de diversidad.

---

## Metodología de diseño de escenarios

- **Un escenario** = un fichero `.settings`. Cada fichero define una simulación completa del ONE: modelo de movimiento, grupos, interfaces, eventos de mensajes, reportes, etc.
- **Objetivo de diseño:** Cubrir distintas **familias** (urban, campus, vehicles, rural, disaster, social, traffic) para que los protocolos de enrutamiento se prueben en regímenes de movilidad, tráfico y recursos variados.
- **Objetivo de diversidad:** Los escenarios no deben ser **linealmente redundantes** (alta correlación en el espacio de features). Se diversifica cambiando estructura (mapa, régimen de movilidad, recursos), no solo parámetros sueltos.
- **Versionado:** El corpus se llama **corpus_v1** para poder convivir con versiones futuras (p. ej. corpus_v2); los scripts usan `--corpus corpus_v1`.

---

## Extracción de features

- Cada `.settings` se **parsea** y se convierte en un **vector de features** de longitud fija.
- Los features son **estables** (reproducibles a partir del fichero) y **reportables** (útiles para papers).
- **Grupos de features:**
  1. **Movilidad / espacio:** **world_area** (Wx×Wy), **aspect_ratio** (min(Wx,Wy)/max(Wx,Wy) ∈ (0,1]), número de nodos (N), densidad (excluida del core por redundancia), velocidad media, ratio de pausa, wait mean, one-hot de modelo de movimiento (WDM, RWP, MapRoute, Cluster, Bus, ShortestPath, External, Linear).
  2. **Contacto:** rango de transmisión, proxy de tasa de contacto (densidad × rango² × velocidad).
  3. **Tráfico:** intervalo medio de eventos, tamaño medio de mensaje, msgTtl, patrón de tráfico (uniform / burst / hub_target), número de generadores de eventos.
  4. **Recursos:** tamaño de buffer, velocidad de transmisión.
  5. **WDM (WorkingDayMovement):** workDayLength, timeDiffSTD, probGoShoppingAfterWork, nrOfMeetingSpots, nrOfOffices, officeSize, nrOfShops, ownCarProb, shopSize, officeWaitTime_mean, shoppingWaitTime_mean, eveningGroupSize_mean, eveningWaitTime_mean (cuando aplica).

- **Número actual:** 46 features por escenario. Se usa un **conjunto core de 24** para validación de diversidad y paper; los **46 extendidos** para exploración y dashboard. Metodología (core vs extended, política NaN, ablación): `analysis/reports/features_core_vs_extended.md`. Lista completa: **[Referencia de features](Features-reference-es)**. Settings no usados: esa página y `reports/features_decision.md`.

---

## Normalización

- Tras la extracción, la matriz **X** se **normaliza con z-score** por feature usando solo valores no-NaN para μ_j y σ_j. Luego los **NaN se imputan a 0** en el espacio estandarizado (las features condicionales actúan como neutras fuera de su familia). Ver `analysis/reports/features_core_vs_extended.md` §4.
  - \( Z_{s,j} = (X_{s,j} - \mu_j) / \sigma_j \); después NaN → 0.
- **Salida:** `features_normalized.csv`, `normalization_params.csv`, `features_core.csv` (24), `features_reduced.csv` (17). La correlación y la distancia se calculan sobre **Z**.

---

## Análisis de correlación

- **Correlación entre escenarios** = correlación entre sus **vectores de features** (filas de Z).
- Para cada par de escenarios (i, k): **Pearson** r(Z_i, Z_k) y **Spearman** (correlación de rangos).
- **Umbral:** Objetivo **|r| < 0,7** en al menos el 95 % de los pares (o 100 % con `--strict`). Un |r| alto indica que los dos escenarios son linealmente similares en el espacio de parámetros.
- **Comparaciones múltiples:** Hay m = n(n−1)/2 pares. Para cada par se contrasta H₀: ρ = 0. Se aplican **FDR (Benjamini–Hochberg)** y **Bonferroni** para controlar falsos descubrimientos. El objetivo es que ningún par tenga a la vez |r| alto y significación tras corrección.

---

## Métricas de distancia

- **Distancia coseno:** 1 − cos_sim(Z_i, Z_k). Mide el **ángulo** entre vectores (0 = misma dirección, 2 = opuestos).
- **Distancia euclídea:** ||Z_i − Z_k||. Mide la diferencia en **magnitud**.
- **Criterio de diversidad:** Distancia coseno mínima **> 0,05**; **ningún par** con cos_dist < 0,05 (no escenarios casi idénticos).

---

## Clustering

- **Método:** Ward (jerárquico) sobre la matriz de features normalizada Z.
- **Salida:** `cluster_assignments.csv` (escenario → cluster), `clustering_report.txt`.
- **Uso:** Identificar clusters de escenarios similares; elegir representantes; diversificar el resto (ver “escenarios a diversificar”).

---

## Análisis basado en outputs

- **Outputs** = métricas de resultado del ONE por escenario: delivery ratio, latency mean, overhead ratio, drop ratio (a partir de MessageStatsReport).
- Se construye un **vector por escenario** con estas métricas, se normaliza y se calculan **Pearson/Spearman y distancias** entre vectores de salida. Así se comprueba redundancia en **comportamiento** (entrega, latencia, etc.), no solo en **parámetros**.

---

## Criterios de diversidad (resumen)

| Criterio | Objetivo |
|----------|----------|
| **Pearson \|r\|** | < 0,7 en ≥95 % de pares (o 100 %) |
| **Distancia coseno (mín)** | > 0,05 |
| **Pares con cos_dist < 0,05** | 0 |
| **Silhouette (opcional)** | > 0,3 para calidad del clustering |

**“Escenario a diversificar”:** Un escenario que aparece en muchos pares con |r| alto o en un cluster denso; se modifican sus `.settings` (speed, waitTime, transmitRange, workDayLength, TTL, buffer, etc.) para alejarlo en el espacio de features. La lista está en `analysis/reports/scenarios_to_diversify.txt`.

---

## Ver también

- [Resumen de resultados](Results-overview-es) — Números y figuras actuales  
- [Visión del corpus](Corpus-overview-es) — Familias y diseño  
- [Referencia del pipeline](Analysis-pipeline-reference-es) — Fases y artefactos  
