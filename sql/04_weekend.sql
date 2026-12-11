WITH paired AS (
  SELECT id,
    AVG(IF(weekend, price, NULL)) AS weekend_price,
    AVG(IF(NOT weekend, price, NULL)) AS weekday_price,
    AVG(IF(weekend, CAST(NOT available AS INT64), NULL)) AS weekend_rate,
    AVG(IF(NOT weekend, CAST(NOT available AS INT64), NULL)) AS weekday_rate
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar` GROUP BY id
)
SELECT COUNT(*) AS compared_listings,
  ROUND(AVG(weekday_price), 2) AS avg_weekday_price,
  ROUND(AVG(weekend_price), 2) AS avg_weekend_price,
  ROUND(AVG(weekend_price - weekday_price), 2) AS avg_price_difference,
  ROUND(100 * AVG(weekday_rate), 2) AS weekday_unavailable_pct,
  ROUND(100 * AVG(weekend_rate), 2) AS weekend_unavailable_pct,
  ROUND(100 * AVG(weekend_rate - weekday_rate), 2) AS unavailable_gap_pp
FROM paired WHERE weekend_price IS NOT NULL AND weekday_price IS NOT NULL
  AND weekend_rate IS NOT NULL AND weekday_rate IS NOT NULL;
