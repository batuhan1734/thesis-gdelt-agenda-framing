/* =========================================================
   GDELT GKG (Partitioned) → ECON_ Theme Panel Dataset
   Period: 2020–2025
   Output tables:
     - YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_YYYY
     - YOUR_PROJECT_ID.YOUR_DATASET.econ_panel_2020_2025
   ========================================================= */
/* =========================================================
   IMPORTANT NOTE ON PROJECT IDENTIFIERS

   The project ID and dataset names used in this SQL script
   have been anonymized and replaced with placeholders
   (e.g., YOUR_PROJECT_ID.YOUR_DATASET) for repository
   publication and reproducibility purposes.

   The original queries were executed on a private
   Google Cloud BigQuery project created for this study.
   Readers intending to reproduce the analysis should
   replace these placeholders with their own project
   and dataset identifiers.

   This modification does not affect the logic, structure,
   or results of the analysis.
   ========================================================= */

-- =========================
-- 0) CONFIG (edit here)
-- =========================
-- Replace with your own project + dataset
-- Example: `project-c568c2d9-61cb-46d2-b63.econ_gkg`
-- In BigQuery UI, you’ll manually edit these identifiers.

-- =========================
-- 1) BUILD YEARLY ANALYSIS TABLE (template)
--    Copy/paste this block and change YYYY + date range
-- =========================

/*
  Creates:
    YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_YYYY

  Notes:
  - Country is assigned by detecting ISO2 tokens in V2Locations.
  - Germany sometimes appears as #GM# in your checks; we include it.
  - Themes are exploded and filtered to ECON_*
  - avg_tone uses the first component of V2Tone (as you did).
*/

CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2020` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,

    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,

    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2020-01-01' AND DATE '2020-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country,
  year,
  month,
  theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;

-- ==========
-- 2021
-- ==========
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2021` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,
    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,
    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2021-01-01' AND DATE '2021-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country, year, month, theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;

-- ==========
-- 2022
-- ==========
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2022` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,
    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,
    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2022-01-01' AND DATE '2022-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country, year, month, theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;

-- ==========
-- 2023
-- ==========
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2023` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,
    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,
    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2023-01-01' AND DATE '2023-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country, year, month, theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;

-- ==========
-- 2024
-- ==========
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2024` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,
    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,
    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2024-01-01' AND DATE '2024-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country, year, month, theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;

-- ==========
-- 2025
-- ==========
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2025` AS
WITH exploded AS (
  SELECT
    SUBSTR(CAST(DATE AS STRING), 1, 8) AS date_str,
    CASE
      WHEN REGEXP_CONTAINS(V2Locations, r'#US#') THEN 'USA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#CN#') THEN 'CHN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#DE#')
        OR REGEXP_CONTAINS(V2Locations, r'#GM#') THEN 'DEU'
      WHEN REGEXP_CONTAINS(V2Locations, r'#GB#') THEN 'GBR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#FR#') THEN 'FRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#JP#') THEN 'JPN'
      WHEN REGEXP_CONTAINS(V2Locations, r'#TR#') THEN 'TUR'
      WHEN REGEXP_CONTAINS(V2Locations, r'#BR#') THEN 'BRA'
      WHEN REGEXP_CONTAINS(V2Locations, r'#IN#') THEN 'IND'
      WHEN REGEXP_CONTAINS(V2Locations, r'#ZA#') THEN 'ZAF'
      WHEN REGEXP_CONTAINS(V2Locations, r'#MX#') THEN 'MEX'
      ELSE NULL
    END AS country,
    theme,
    SAFE_CAST(SPLIT(V2Tone, ',')[OFFSET(0)] AS FLOAT64) AS avg_tone
  FROM
    `gdelt-bq.gdeltv2.gkg_partitioned`,
    UNNEST(SPLIT(Themes, ';')) AS theme
  WHERE
    DATE(_PARTITIONTIME) BETWEEN DATE '2025-01-01' AND DATE '2025-12-31'
    AND theme LIKE 'ECON_%'
),
typed AS (
  SELECT
    country,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y%m%d', date_str)) AS year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y%m%d', date_str)) AS month,
    theme,
    avg_tone
  FROM exploded
  WHERE country IS NOT NULL
)
SELECT
  country, year, month, theme,
  COUNT(*) AS article_count,
  AVG(avg_tone) AS avg_tone,
  AVG(CASE WHEN avg_tone < -1 THEN 1 ELSE 0 END) AS neg_ratio,
  AVG(CASE WHEN avg_tone >  1 THEN 1 ELSE 0 END) AS pos_ratio
FROM typed
GROUP BY country, year, month, theme
;


-- =========================
-- 2) BUILD PANEL TABLE (2020–2025)
-- =========================
CREATE OR REPLACE TABLE
  `YOUR_PROJECT_ID.YOUR_DATASET.econ_panel_2020_2025` AS
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2020`
UNION ALL
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2021`
UNION ALL
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2022`
UNION ALL
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2023`
UNION ALL
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2024`
UNION ALL
SELECT * FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_analysis_2025`
;


-- =========================
-- 3) QUICK VALIDATION CHECKS
--    (keep these at the end)
-- =========================
SELECT
  MIN(year) AS min_year,
  MAX(year) AS max_year,
  COUNT(DISTINCT country) AS n_countries,
  COUNT(*) AS n_rows
FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_panel_2020_2025`
;

SELECT
  COUNT(DISTINCT country) AS n_countries,
  ARRAY_AGG(DISTINCT country ORDER BY country) AS countries
FROM `YOUR_PROJECT_ID.YOUR_DATASET.econ_panel_2020_2025`
;
