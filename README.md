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
| **05-corpus** | Corpus design, scenario index, and family pages | Corpus-overview, Directory-structure, Scenario-catalog, Scenario-details, Urban/Campus/Vehicle/Rural/Disaster/Social/Traffic-scenarios |

Each topic has an English (e.g. `Home.md`) and a Spanish (e.g. `Home-es.md`) file.

---

## Quick file list

- **Home / estado del benchmark:** `01-home/Home.md`, `01-home/Home-es.md`
- **Resultados y diversidad:** `04-results/Results-overview.md`, `04-results/Diversity-status.md` (+ `-es`)
- **Referencia de features (46):** `03-reference/Features-reference.md` (+ `-es`)
- **Metodología:** `03-reference/Methodology.md` (+ `-es`)
- **Guía rápida / instalación:** `02-guide/Quickstart.md`, `02-guide/Installation.md` (+ `-es`)
- **Catálogo y detalle de escenarios:** `05-corpus/Scenario-catalog.md`, `05-corpus/Scenario-details.md`, `05-corpus/*-scenarios.md` (60 escenarios, páginas por familia) (+ `-es`)

---

## How to publish to GitHub Wiki

GitHub Wiki uses page names for links. Top-level pages use flat names (e.g. `[Quickstart](Quickstart)`). Scenario pages use nested paths (e.g. `scenarios-en/urban/U1_CBD_Commuting_HelsinkiMedium`) for child pages.

1. **Clone the wiki repo** (if you use a separate wiki repo):
   ```bash
   git clone https://github.com/USER/REPO.wiki.git
   cd REPO.wiki
   ```
2. **Copy all content.** Run from the wiki repo root (adjust `WIKI_ROOT` to the path of `.wiki-clone`):
   ```bash
   WIKI_ROOT=../scenarios/.wiki-clone   # adjust path as needed

   # Top-level pages (flatten)
   for d in 01-home 02-guide 03-reference 04-results 05-corpus; do
     cp $WIKI_ROOT/$d/*.md . 2>/dev/null
   done

   # Scenario pages (preserve directory structure for child-page links)
   cp -r $WIKI_ROOT/05-corpus/scenarios-en . 2>/dev/null
   cp -r $WIKI_ROOT/05-corpus/scenarios-es . 2>/dev/null
   ```
3. **Set the wiki Home:** In GitHub Wiki settings, the default page is "Home" — so `Home.md` is the main page.
4. Commit and push the wiki.

Internal links like `[Results overview](Results-overview)` work because the page name is the file name without `.md`. Scenario links like `[U1](scenarios-en/urban/U1_CBD_Commuting_HelsinkiMedium)` work because GitHub Wiki supports child pages with slashes in the path.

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
| Urban-scenarios | Urban-scenarios-es | 05-corpus |
| Campus-scenarios | Campus-scenarios-es | 05-corpus |
| Vehicle-scenarios | Vehicle-scenarios-es | 05-corpus |
| Rural-scenarios | Rural-scenarios-es | 05-corpus |
| Disaster-scenarios | Disaster-scenarios-es | 05-corpus |
| Social-scenarios | Social-scenarios-es | 05-corpus |
| Traffic-scenarios | Traffic-scenarios-es | 05-corpus |
