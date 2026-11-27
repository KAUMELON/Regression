# Regression Analysis

A Quarto book on linear, diagnostic and nonlinear regression models for agricultural research, covering the Kerala Agricultural University courses **STAT 567 Regression Analysis (1+1)** and **STAT 521 Applied Regression Analysis (2+1)**.

Author: Dr. Pratheesh P. Gopinath, Department of Agricultural Statistics, College of Agriculture, Vellayani.
Published by PAPAYA, Statoberry LLP. Online edition licensed under CC BY-NC-ND 4.0.

## Building the book

Requirements: R (with `knitr`, `rmarkdown`, `MASS`, `car`, `lmtest`, `nlme`, `kableExtra`) and Quarto.

```
quarto render
```

The website is written to `docs/` (serve with GitHub Pages from `main` / `docs`).
Data sets are in `csv/`; `data-raw/make_data.R` regenerates them.
