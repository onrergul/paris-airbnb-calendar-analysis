WITH per_listing AS (
  SELECT id, COUNT(*) AS days, SUM(IF(NOT available, price, 0)) AS listed_value
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar` GROUP BY id
)
SELECT
  COUNT(*) AS listing_rows, SUM(days) AS total_listing_days,
  MIN(days) AS min_days_per_listing, MAX(days) AS max_days_per_listing,
  SUM(listed_value) AS listed_value_unavailable_days,
  ROUND(SAFE_DIVIDE(SUM(listed_value), SUM(days)), 4) AS value_per_observed_day,
  ROUND(AVG(ROUND(listed_value / days, 2)), 4) AS mean_listing_rate_after_rounding
FROM per_listing;
