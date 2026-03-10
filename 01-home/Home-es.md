# the-one-scenario-corpus — Wiki Inicio

**Español** | [English](Home)

---

## Resumen

**the-one-scenario-corpus** es un **corpus de escenarios y pipeline de análisis** para el simulador [The ONE](https://akeranen.github.io/the-one/) (Opportunistic Network Environment). Proporciona:

- **60 escenarios de simulación** (ficheros `.settings`) organizados en 7 familias
- **Extracción de features, análisis de correlación, clustering y validación basada en outputs**
- **Un dashboard interactivo** para explorar resultados

El objetivo es ofrecer un **benchmark reproducible** con **escenarios diversos y no redundantes** para evaluar protocolos de enrutamiento en redes oportunistas (DTN/OppNets)—por ejemplo para tesis o artículos.

---

## Por qué existe este corpus

- Los protocolos de enrutamiento deben probarse en escenarios **variados**; si todos son linealmente similares, los resultados son redundantes.
- Construimos un **vector de features** por escenario a partir de su `.settings` y comprobamos la **correlación** y **distancia** entre escenarios para que el corpus sea **diverso** y útil como benchmark.
- Criterios: baja correlación lineal (|r| < 0,7), distancia coseno mínima entre escenarios y (opcionalmente) clustering y análisis basado en outputs.

---

## Estado actual

| Concepto | Valor |
|----------|--------|
| **Corpus** | corpus_v1 |
| **Escenarios** | 60 |
| **Familias** | 7 (Urban, Campus, Vehicles, Rural, Disaster, Social, Traffic) |
| **Features core (diversidad)** | 24 |
| **Features extendidas** | 46 |
| **Implementado** | Extracción de features, normalización, correlación Pearson/Spearman, distancia coseno y euclídea, clustering Ward, figuras, métricas de salida, dashboard |

---

## Resultados clave (ejecución actual — core 24)

La referencia de diversidad y benchmark usa las **24 features core** (ver [Referencia de features](Features-reference-es)).

| Métrica | Valor |
|--------|--------|
| **Escenarios** | 60 |
| **Features core (d)** | 24 |
| **Pearson max \|r\|** | **0,9708** (U11↔U12) |
| **Pares con \|r\| ≥ 0,7** | **88 (5,0 %)** |
| **Pares con \|r\| < 0,7** | **95,0 %** |
| **Objetivo** | \|r\| < 0,7 en ≥95 % de pares |
| **Distancia coseno mín.** | **0,0295** |
| **Silhouette (k=7)** | **0,3227** |

**Criterios de diversidad:** Evaluados en espacio core 24. 10 escenarios se movieron a `corpus_dropped_v1/` (alta correlación / redundancia narrativa). Ver [Resumen de resultados](Results-overview-es) y [Estado de diversidad](Diversity-status-es).

---

## Gráficos clave

Las 7 figuras se generan con el pipeline y están en `scenarios/analysis/figures/`. Página completa con leyendas, informes y datos: **[Figuras](Figures-es)**.

| Figura | Descripción |
|--------|-------------|
| **Heatmap Pearson** | Correlación entre vectores de features (70×70) |
| **Heatmap Spearman** | Correlación de rangos entre vectores de features |
| **Histograma Pearson** | Distribución del |r| por pares (objetivo: mayoría &lt; 0,7) |
| **Histograma Spearman** | Distribución del |r| de Spearman |
| **Scatter PCA** | Proyección 2D de escenarios en el espacio de features |
| **Scatter par max-|r|** | Los dos escenarios más correlacionados |
| **Heatmap outputs** | Correlación entre métricas de salida (delivery, latency, overhead, drops) |

![Heatmap Pearson](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/heatmap_pearson.png)  
![Histograma Pearson](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/histogram_correlations_pearson.png)  
![Scatter PCA](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/scatter_pca_regression.png)  
![Heatmap outputs](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/heatmap_pearson_outputs.png)

*También: [Heatmap Spearman](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/heatmap_spearman.png), [Histograma Spearman](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/histogram_correlations_spearman.png), [Scatter par max-r](https://github.com/Radega1993/the-one-scenario-corpus/raw/main/scenarios/analysis/figures/scatter_max_r_pair_regression.png) — ver [Figuras](Figures-es) para todas con leyendas.*

---

## Enlaces rápidos

| Página | Descripción |
|--------|-------------|
| [Quickstart](Quickstart-es) | Instalar, ejecutar escenarios, pipeline, dashboard |
| [Metodología](Methodology-es) | Diseño de escenarios y features; correlación, distancia, clustering |
| [Referencia de features](Features-reference-es) | Los 46 features (descripción, origen); settings no usados y por qué |
| [Resumen de resultados](Results-overview-es) | Hallazgos principales y enlaces a resultados detallados |
| [Figuras](Figures-es) | Las 7 figuras, informes y datos (con imágenes) |
| [Visión del corpus](Corpus-overview-es) | Familias y diseño global del corpus |
| [Familias de escenarios](Corpus-overview-es#familias) | Una página por familia (Urban, Campus, …) |
| [Catálogo de escenarios](Scenario-catalog-es) | Listado detallado y fichas por escenario |

---

## Cómo empezar

1. **Clonar** el repositorio (y tener el simulador The ONE compilado).
2. Seguir **[Quickstart](Quickstart-es)** para ejecutar escenarios y el pipeline de análisis.
3. Abrir el **dashboard**: `streamlit run scenarios/analysis/dashboard.py`

Para documentación completa, ver el [README](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/README.md) en el repo.
