# Wiki content — the-one-scenario-corpus

This folder (`.wiki-clone`) contains **Markdown pages** for the project's **GitHub Wiki**, in **English and Spanish**. The structure below makes it easy to find the file you need.

---

## Structure (where to find what)

| Folder | Content | Files (EN + ES) |
|--------|---------|------------------|
| **01-home** | Entry point, overview, key results | Home, Home-es |
| **02-guide** | How to run and reproduce | Quickstart, Installation, Reproducibility, Roadmap |
| **03-reference** | Methodology and feature/resource reference | Methodology, Features-reference, Analysis-pipeline-reference |
| **04-results** | Correlation, diversity, figures | Results-overview, Diversity-status, Figures |
| **05-corpus** | Corpus design and scenario index | Corpus-overview, Directory-structure, Scenario-catalog, Scenario-details |
| **06-families** | One page per scenario family | Urban, Campus, Vehicle, Rural, Disaster, Social, Traffic |

Each topic has an English (e.g. `Home.md`) and a Spanish (e.g. `Home-es.md`) file.

---

## Quick file list

- **Home / estado del benchmark:** `01-home/Home.md`, `01-home/Home-es.md`
- **Resultados y diversidad:** `04-results/Results-overview.md`, `04-results/Diversity-status.md` (+ `-es`)
- **Referencia de features (46):** `03-reference/Features-reference.md` (+ `-es`)
- **Metodología:** `03-reference/Methodology.md` (+ `-es`)
- **Guía rápida / instalación:** `02-guide/Quickstart.md`, `02-guide/Installation.md` (+ `-es`)
- **Catálogo y detalle de escenarios:** `05-corpus/Scenario-catalog.md`, `05-corpus/Scenario-details.md` (60 escenarios uno a uno), `06-families/*.md` (+ `-es`)

---

## How to publish to GitHub Wiki

GitHub Wiki uses a **flat** list of pages. Links in the markdown use page names without path (e.g. `[Quickstart](Quickstart)`).

1. **Clone the wiki repo** (if you use a separate wiki repo):
   ```bash
   git clone https://github.com/USER/REPO.wiki.git
   cd REPO.wiki
   ```
2. **Copy all `.md` files from every subfolder to the wiki root** (flatten). So:
   - `01-home/Home.md` → `Home.md`
   - `02-guide/Quickstart.md` → `Quickstart.md`
   - etc.
   You can use a script or:
   ```bash
   for d in 01-home 02-guide 03-reference 04-results 05-corpus 06-families; do cp .wiki-clone/$d/*.md . 2>/dev/null; done
   ```
   (run from the wiki repo root, adjusting the path to `.wiki-clone`).
3. **Set the wiki Home:** In GitHub Wiki settings, the default page is "Home" — so `Home.md` is the main page.
4. Commit and push the wiki.

Internal links like `[Results overview](Results-overview)` will work because the page name is the file name without `.md`.

---

## Page list (EN + ES)

| English | Spanish | Folder |
|---------|---------|--------|
| Home | Home-es | 01-home |
| Quickstart | Quickstart-es | 02-guide |
| Installation | Installation-es | 02-guide |
| Reproducibility | Reproducibility-es | 02-guide |
| Roadmap | Roadmap-es | 02-guide |
| Methodology | Methodology-es | 03-reference |
| Features-reference | Features-reference-es | 03-reference |
| Analysis-pipeline-reference | Analysis-pipeline-reference-es | 03-reference |
| Results-overview | Results-overview-es | 04-results |
| Diversity-status | Diversity-status-es | 04-results |
| Figures | Figures-es | 04-results |
| Corpus-overview | Corpus-overview-es | 05-corpus |
| Directory-structure | Directory-structure-es | 05-corpus |
| Scenario-catalog | Scenario-catalog-es | 05-corpus |
| Scenario-details | Scenario-details-es | 05-corpus |
| Urban-scenarios | Urban-scenarios-es | 06-families |
| Campus-scenarios | Campus-scenarios-es | 06-families |
| Vehicle-scenarios | Vehicle-scenarios-es | 06-families |
| Rural-scenarios | Rural-scenarios-es | 06-families |
| Disaster-scenarios | Disaster-scenarios-es | 06-families |
| Social-scenarios | Social-scenarios-es | 06-families |
| Traffic-scenarios | Traffic-scenarios-es | 06-families |
