# RDMAI WS 2026/27 · Team [name] · Pricing for LOLA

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

## Run
Open R in this folder: `source("R/02_experiment.R")`. Needs R packages: readr, dplyr, ggplot2.

## Status
R/02_experiment.R has not been run yet. analysis/simulate.py (Python) ran on made-up answers; effects are assumptions.
