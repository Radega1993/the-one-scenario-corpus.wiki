## Escenario U1 — U1_CBD_Commuting_HelsinkiMedium

### 1. Visión general

- **ID de escenario:** U1  
- **Nombre:** U1_CBD_Commuting_HelsinkiMedium  
- **Familia:** Urban  
- **Fichero .settings:** `corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiMedium.settings`

**Objetivo**

Este escenario modela el **commuting en el distrito de negocios (CBD)** sobre el mapa HelsinkiMedium: oficinas concentradas en el centro, picos de movilidad mañana/tarde, y peatones que usan una línea de bus como *data mule*. Es el **escenario urbano de referencia con WorkingDayMovement (WDM)**, combinando **movilidad home–office–ocio** con un bus portador y un único flujo de tráfico para estudiar cómo la estructura de commuting afecta al routing DTN.

### 2. Configuración del escenario (features core)

Valores tomados de `analysis/data/features.csv` (raw) mapeados al subconjunto de 24 core:

| Feature | Valor | Comentario |
|---------|-------|------------|
| world_area | 63,746,480.0 | 8495 m × 7504 m (HelsinkiMedium) |
| aspect_ratio | 0.8833 | Rectángulo CBD (min/max de worldSize) |
| N | 81 | 1 bus + 80 peatones |
| nrofHostGroups | 2 | Grupo bus + grupo peatones WDM |
| speed_mean | 8.5 | Media entre bus (7–10 m/s) y peatones (0.5–1.5 m/s) |
| wait_mean | 20.0 | Esperas medias cortas entre movimientos |
| mm_WDM | 1 | WorkingDayMovement presente (peatones) |
| mm_RWP | 0 | Sin RandomWaypoint |
| mm_MapRoute | 0 | Rutas de mapa solo vía la pila WDM |
| mm_Cluster | 0 | Sin ClusterMovement |
| mm_Bus | 1 | BusMovement presente (Group1) |
| mm_Linear | 0 | Sin LinearMovement |
| transmitRange | 10.0 | Radio de corta distancia (bt0.transmitRange) |
| bufferSize | 43,000,000.0 | ~43 MB por defecto (algunos grupos 45–48 MB) |
| transmitSpeed | 2,400,000.0 | 2.4 MB/s |
| msgTtl | 9,500.0 | TTL de mensajes en segundos (~2.6 h) |
| event_interval_mean | 40.0 | Media de Events1.interval (35–45 s) |
| event_size_mean | 100,000.0 | Mensajes de ~100 kB (80–120 kB) |
| nrof_event_generators | 1 | Único flujo de eventos (Events1) |
| pattern_burst | 0 | Sin ventanas burst explícitas (intervalo uniforme) |
| pattern_hub_target | 0 | Sin patrón hub-target (destinos aleatorios) |
| workDayLength | 28,800.0 | Jornada laboral de 8 h para grupos WDM |
| ownCarProb | 0.0 | Sin coche propio (bus + caminar) |
| clusterRange_mean | — | No aplica (sin ClusterMovement) |

### 3. Modelo de movilidad

La movilidad combina **rutas de bus** y **WorkingDayMovement** sobre los ficheros de carreteras y localizaciones de **HelsinkiMedium**:

- **Mundo y mapa**: `MovementModel.worldSize = 8495, 7504`; `MapBasedMovement.mapFile1 = data/HelsinkiMedium/roads.wkt`.  
- **Grupo 1 (bus)**: `BusMovement` sobre `A_bus.wkt`, 1 host (`Group1.nrofHosts = 1`) con velocidad 7–10 m/s y esperas cortas (10–30 s). El bus actúa como **mule de datos móvil** a través del CBD.  
- **Grupo 2 (peatones)**: `WorkingDayMovement` con hogares, oficinas y puntos de encuentro de `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt`; 80 hosts.  
  - **Comportamiento hogar/oficina**: `workDayLength = 28800` (8 h) y `timeDiffSTD = 1200`, de modo que los picos de commuting de mañana/tarde se **ensanchan ~20 min**.  
  - **Concentración de oficinas**: `nrOfOffices = 12`, `officeSize = 60`, modelando un CBD denso con oficinas grandes.  
  - **Actividad de tarde/ocio**: `nrOfMeetingSpots = 10`, `nrOfShops = 15`, tamaños de grupo 1–5, con esperas 300–1800 s en puntos de ocio.

En conjunto, los nodos se desplazan de casa a oficinas concentradas en el CBD y luego a actividades de tarde/ocio, con el bus aportando conectividad adicional a través del mapa.

### 4. Patrón de tráfico

El tráfico lo genera un único **MessageEventGenerator**:

- `Events.nrof = 1`, `Events1.class = MessageEventGenerator`.  
- **Intervalo**: `Events1.interval = 35, 45` → media ≈ **40 s**, tráfico continuo de tasa moderada.  
- **Tamaño**: `Events1.size = 80k, 120k` → media ≈ **100 kB**.  
- **Orígenes/destinos**: `Events1.hosts = 0, 81` (todos los hosts del escenario); los destinos son aleatorios según el comportamiento por defecto de The ONE; `Events1.prefix = M`.

Esto define una **carga moderada y estable** sobre los commuters del CBD y el bus mule, sin flujos secundarios ni patrones hub-target explícitos.

### 5. Características distintivas

Aspectos que hacen a U1 distintivo dentro de la familia urban:

- **Pila WDM completa sobre un mapa real (HelsinkiMedium)** con oficinas concentradas en el CBD y picos de commuting claros mañana/tarde.  
- Combinación de **peatones WDM + bus mule**, sin coches privados (`ownCarProb = 0`).  
- Tráfico moderado y continuo (intervalo ≈40 s, mensajes ~100 kB) durante una jornada de 8 h, como **escenario de referencia** más que como stress test extremo.  
- Sirve como ancla para comparar variantes que cambian densidad, workDayLength, colas pesadas de espera u extremos de tráfico (micro-movilidad, hotspots de congestión, jornada corta/larga, etc.).

### 6. Correlación con otros escenarios (core 24)

En el espacio de **24 features core** (`correlation_pearson_core24.csv`):

- **Más similares (top 3):**
  - U4_CongestionHotspot_HelsinkiMedium — r ≈ **0.95**  
  - V4_CarOwnership_0_HelsinkiMedium (internamente V6\_CarOwnership\_0\_HelsinkiMedium) — r ≈ **0.94**  
  - U6_OfficeWaitHeavyTail_HelsinkiMedium — r ≈ **0.90**  
- **Más distintos (top 3)** (mínima \|r\|):
  - C6_EmergencyDrill_Evacuation — r ≈ **0.00**  
  - R2_VillagesTrails_ThreeClusters — r ≈ **-0.03**  
  - V1_TaxiLow_HelsinkiMedium — r ≈ **0.04**

El listado completo de pares está en `analysis/reports/correlation_core24_report.txt`.

### 7. Cluster (agrupamiento)

En el clustering Ward k=7 sobre las 24 core (`cluster_assignments_core24.csv`), este escenario pertenece a:

- **Cluster 1** — cluster urbano/vehicular con WDM + bus, mapa HelsinkiMedium, N medio–alto y movilidad mixta peatón+bus.

### 8. Posición en PCA (opcional)

*(Pendiente)* — Coordenadas PC1 / PC2 si se usan en las figuras.

### 9. Parámetros no-core adicionales

*(Pendiente)* — Parámetros relevantes que no están en las 24 core (p. ej. distribución detallada de oficinas, tiempos de espera Pareto en oficina/tiendas, etc.).

### 10. Resultados de simulación (opcional)

*(Pendiente)* — Si hay simulaciones, resumir métricas por escenario (delivery ratio, latencia media, overhead, etc.).


