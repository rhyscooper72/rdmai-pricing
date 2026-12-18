# RDMAI WS 2026/27 · Team Pricing 1 · Pricing for LOLA

**Question:** Do professionals think a student discount is fair, and does it help if we explain why?

Status: intermediate presentation, 16 Dec 2026. Plan and draft scripts. No real data yet.

## Files
| File | What it holds |
|---|---|
| PROJECT.md | Context file for the AI agent (copy to CLAUDE.md) |
| research_design.md | The question, design, data, analysis plan |
| claims_ledger.md | Every claim with a source we opened |
| log.md | One line per agent session |
| experiment/design.csv | The 6 versions (cells) and their wording |
| survey/items.csv | Questions asked after each version |
| data/DATA_NOTES.md | Data sources, what is stored, privacy |
| R/02_experiment.R | Builds vignettes, tests the analysis on simulated answers |
| analysis/simulate.py | The same test in Python; source of the table in the 16 Dec slides |

## Run
Open R in this folder: `source("R/02_experiment.R")`. Needs R packages: readr, dplyr, ggplot2.

## Status
R/02_experiment.R and analysis/simulate.py both run on made-up answers (16 Dec 2026, R 4.3.3); effects are assumptions.
The cell means differ slightly between the two because R and Python draw different random numbers.
