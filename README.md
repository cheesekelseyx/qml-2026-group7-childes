# Group 7: Fletcher Corpus analysis

**Project:** Age-group differences in children's mean length of utterance: A Bayesian analysis of the Fletcher Corpus.

**Members (exam numbers):** B321519, B316104, B307940.

**Repository:** [cheesekelseyx/qml-2026-group7-childes](https://github.com/cheesekelseyx/qml-2026-group7-childes).

**Online report:** [Read the report online](https://cheesekelseyx.github.io/qml-2026-group7-childes/).

This project compares mean length of utterance in words (MLUw) between 24 three-year-olds and 24 five-year-olds in the Fletcher Corpus, accounting for sex with a Bayesian lognormal regression. The PDF and HTML are generated from `CHILDES_submission.qmd`. The HTML has expandable code blocks, and the PDF displays the code in full.

## Files

- `submission.pdf` and `submission.html`: the report in two formats.
- `index.html`: the same HTML report used as the GitHub Pages homepage.
- `CHILDES_submission.qmd`: the report and executable R analysis.
- `_quarto.yml`: project settings. The QMD header defines the output formats, with layout in `print.typ` and `report.css`.
- `references.bib` and `apa.csl`: bibliography and citation style.
- `CHILDES_Group7.Rproj`: RStudio project.
- `Fletcher/3/` and `Fletcher/5/`: 48 selected source CHAT transcripts.
- `fletcher_results/child_mluw.csv`: the 48-child dataset used in the regression.
- `fletcher_results/utterance_audit.csv`: raw and cleaned utterances, word counts and exclusion decisions.
- `fletcher_results/fletcher_model.rds`: the fitted model.
- `fletcher_results/sessionInfo.txt`: R and package versions.

## Reproduce

1. Extract the archive into a folder, keeping its structure.
2. Install R and Quarto. This version was rendered with R 4.6.1 and Quarto 1.10.19. See `fletcher_results/sessionInfo.txt` for the R session and package versions.
3. Open `CHILDES_Group7.Rproj` in RStudio, or use the extracted folder as your working directory.
4. Install the required R packages if needed:

```r
install.packages(c("tidyverse", "brms", "posterior", "ggdist", "tidybayes", "knitr", "rmarkdown"))
```

5. Render both formats:

```sh
quarto render
```

For a single format, use `quarto render CHILDES_submission.qmd --to html` or `quarto render CHILDES_submission.qmd --to typst`. The latter produces `submission.pdf`. The PDF does not require a separate TeX installation. The layout requests Times New Roman and Consolas; install these fonts or change `mainfont` and `codefont` in the YAML header of `CHILDES_submission.qmd` if reproducing on a system without them.

The report reuses the supplied model with `file_refit = "on_change"`. Changes to the data or model specification can trigger a refit, which requires a working Stan backend and compiler. The model uses four chains, 2,000 iterations per chain (1,000 warmup) and seed 1234.

## Source and attribution

The 48 selected transcripts come from the three- and five-year-old groups in the Fletcher Corpus in CHILDES.

- Corpus documentation: https://talkbank.org/childes/access/Eng-UK/Fletcher.html
- Corpus DOI: https://doi.org/10.21415/T51P55
- Fletcher, P., & Garman, M. (1988). Normal language development and language impairment: Syntax and beyond. *Clinical Linguistics & Phonetics, 2*(2), 97-113. https://doi.org/10.3109/02699208808985246

Use the corpus material in accordance with TalkBank's conditions.
