-- Country attribution at the economic-news record level, before theme expansion.
DECLARE start_date DATE DEFAULT DATE '2020-01-01';
DECLARE end_date DATE DEFAULT DATE '2025-12-31';
WITH records AS (
  SELECT DATE_TRUNC(PARSE_DATE('%Y%m%d', SUBSTR(CAST(DATE AS STRING), 1, 8)), MONTH) AS month,
    ARRAY(SELECT country FROM UNNEST(['USA','CHN','DEU','GBR','FRA','JPN','TUR','BRA','IND','ZAF','MEX']) country WITH OFFSET pos
          WHERE REGEXP_CONTAINS(V2Locations, [r'#US#',r'#CN#',r'#(DE|GM)#',r'#GB#',r'#FR#',r'#JP#',r'#TR#',r'#BR#',r'#IN#',r'#ZA#',r'#MX#'][OFFSET(pos)])
          ORDER BY pos) AS matches
  FROM `gdelt-bq.gdeltv2.gkg_partitioned`
  WHERE DATE(_PARTITIONTIME) BETWEEN start_date AND end_date
    AND EXISTS (SELECT 1 FROM UNNEST(SPLIT(Themes, ';')) theme WHERE theme LIKE 'ECON_%')
)
SELECT month, country, COUNT(*) AS mentioning_records,
  COUNTIF(ARRAY_LENGTH(matches)>1) AS multi_country_mentions,
  SAFE_DIVIDE(COUNTIF(ARRAY_LENGTH(matches)>1), COUNT(*)) AS multi_country_share,
  COUNTIF(pos=0) AS first_match_count,
  SUM(1.0 / ARRAY_LENGTH(matches)) AS fractional_count
FROM records CROSS JOIN UNNEST(matches) country WITH OFFSET pos
GROUP BY month, country ORDER BY month, country;
