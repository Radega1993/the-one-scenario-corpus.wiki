## Escenarios Campus (6)

Esta página resume los escenarios de la **familia Campus** y enlaza a la documentación completa por escenario (ES). Estos escenarios cubren regímenes DTN complementarios: oleadas periódicas, estancias largas de baja movilidad, bursts por ventanas temporales y evacuación direccional.

### Índice

| ID | Escenario (página) | Fichero settings | Idea central |
|----|---------------------|------------------|--------------|
| C1 | [C1_Campus_ClassChange](scenarios-es/campus/C1_Campus_ClassChange-es) | `corpus_v1/02_campus/C1_Campus_ClassChange.settings` | Oleadas periódicas por cambio de clase (~50 min) |
| C2 | [C2_ExamDay_LongStays](scenarios-es/campus/C2_ExamDay_LongStays-es) | `corpus_v1/02_campus/C2_ExamDay_LongStays.settings` | Baja movilidad + estancias largas + TTL corto con mayor carga |
| C3 | [C3_Hackathon_24h](scenarios-es/campus/C3_Hackathon_24h-es) | `corpus_v1/02_campus/C3_Hackathon_24h.settings` | Ejecución 24 h, movilidad muy baja, TTL largo |
| C4 | [C4_Stadium_IngressEgress](scenarios-es/campus/C4_Stadium_IngressEgress-es) | `corpus_v1/02_campus/C4_Stadium_IngressEgress.settings` | Dos bursts por ventanas (entrada/salida) |
| C7 | [C7_Library_Quiet](scenarios-es/campus/C5_Library_Quiet-es) | `corpus_v1/02_campus/C5_Library_Quiet.settings` | Baseline “quiet” de estancias largas (velocidad muy baja, esperas largas) |
| C8 | [C8_EmergencyDrill_Evacuation](scenarios-es/campus/C6_EmergencyDrill_Evacuation-es) | `corpus_v1/02_campus/C6_EmergencyDrill_Evacuation.settings` | Evacuación direccional (LinearMovement, flujo rápido) |

### Nota sobre IDs vs nombres de fichero

Dos ficheros `.settings` de Campus tienen un ID interno (`Scenario.name`) distinto al prefijo del nombre del fichero:

- `C5_Library_Quiet.settings` define **`Scenario.name = C7_Library_Quiet`**.
- `C6_EmergencyDrill_Evacuation.settings` define **`Scenario.name = C8_EmergencyDrill_Evacuation`**.

Las páginas enlazadas arriba documentan los **nombres internos** usados por el pipeline de análisis (features, correlaciones, clusters, outputs).

