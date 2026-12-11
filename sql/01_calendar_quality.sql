WITH daily AS (
  SELECT * FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar`
),
keys AS (
  SELECT id, date, COUNT(*) AS n FROM daily GROUP BY id, date
)
SELECT
  MIN(date) AS first_date, MAX(date) AS last_date,
  COUNT(*) AS total_rows, COUNT(DISTINCT id) AS listings,
  COUNTIF(id IS NULL OR date IS NULL) AS missing_key_rows,
  (SELECT COUNTIF(n > 1) FROM keys) AS duplicated_listing_day_keys,
  COUNTIF(available IS NULL) AS unknown_availability_days,
  COUNTIF(NOT available) AS unavailable_nights,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(NOT available), COUNT(available)), 2) AS unavailable_pct_known_days,
  COUNTIF(price IS NULL) AS missing_price_days,
  ROUND(AVG(price), 2) AS avg_listed_price,
  SUM(price) AS listed_value_all_days,
  SUM(IF(NOT available, price, NULL)) AS listed_value_unavailable_days
FROM daily;
