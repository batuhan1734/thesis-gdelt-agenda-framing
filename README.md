# Framing and Agenda-Setting of Global Economic News:  
A Big Data Analysis Using GDELT Data (2020–2025)
*Appendix repository supporting the empirical analysis of the dissertation.*

## Research Context

This dissertation examines how global economic news is framed and prioritized
across countries by applying the concepts of framing and agenda-setting to
large-scale news data. Using the GDELT 2.0 Global Knowledge Graph, the study
constructs a country–month panel dataset of economy-related news coverage
published between 2020 and 2025. The empirical analysis combines descriptive
statistics with dimensionality reduction, clustering techniques, and fixed
effects panel regression to identify cross-national patterns in news volume,
thematic emphasis, and sentiment orientation. In addition to the quantitative
big data analysis, the study incorporates qualitative insights derived from the
combined perspectives of six expert participants, whose evaluations are used
to contextualize and interpret the observed empirical patterns. This mixed-
methods approach contributes to the literature on international political
communication by demonstrating how economic narratives vary systematically
across countries and over time.

# Thesis Appendix Repository

This repository contains the supplementary materials (Appendix) for the dissertation:

**Framing and Agenda-Setting of Global Economic News:  
A Big Data Analysis Using GDELT Data (2020–2025)**

The purpose of this repository is to support transparency and reproducibility by
providing access to the analytical code, queries, and selected outputs used in
the empirical analysis.

---

## Repository Structure

- **sql/**  
  Final BigQuery SQL scripts used to extract, filter, and aggregate the
  GDELT 2.0 Global Knowledge Graph data. These scripts generate the
  ECON-themed country–month panel dataset used in the analysis.

- **[Analysis notebook](DissertationColab%20.ipynb)**  
  Google Colab notebooks containing the main analytical workflow, including
  data preparation, dimensionality reduction, clustering, and panel regression
  analysis.

- **Screenshot PNG files in the repository root**  
  Static visual outputs exported from Tableau Public and used in the dissertation
  to illustrate descriptive trends and comparative patterns.

Raw data is available through the BigQuery source below.

---

## Note on BigQuery Project Identifiers

For public release, project and dataset identifiers in the BigQuery SQL scripts
have been anonymized and replaced with generic placeholders
(e.g., `YOUR_PROJECT_ID.YOUR_DATASET`).

The original queries were executed on a private Google Cloud BigQuery project
created specifically for this research. Replacing these identifiers does not
affect the structure, logic, or results of the analysis. Researchers wishing to
replicate the study should substitute the placeholders with their own project
and dataset names.

---

## Data Source

The empirical analysis is based on the **GDELT 2.0 Global Knowledge Graph (GKG)**,
accessed via Google BigQuery. The dataset covers international news content
published between 2020 and 2025 and is filtered for economy-related themes.

Due to size and access constraints, the raw GDELT data is not included in this
repository.

---

## Reproducibility Overview

To reproduce the analytical workflow at a high level:

1. Execute the SQL scripts in the `sql/` directory within Google BigQuery to
   construct the analytical dataset.
2. Run the notebooks in the repository root using Google Colab or a
   compatible Python environment.
3. Descriptive visualizations used in the dissertation are provided as static
   outputs in the repository root.

---

## Purpose of the Repository

This repository is intended as a methodological appendix to the dissertation.
It is not designed as a standalone software package but as supporting material
to document the analytical process and enhance research transparency.

---

## Citation

If referencing this repository, please cite it as an appendix to the associated
dissertation.

## Country attribution sensitivity

The published panel assigns each record to the first matching country in SQL priority order. Mentions identify locations discussed in coverage. One article can mention multiple countries and contribute to multiple themes. Run [the attribution check](sql/02_country_sensitivity.sql) to compare first-match and fractional attribution by month. The latter divides one record equally among its matched countries. Set the date range before running in BigQuery.
