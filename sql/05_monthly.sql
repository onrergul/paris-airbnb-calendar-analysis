SELECT DATE_TRUNC(date, MONTH) AS month_start, COUNT(DISTINCT date) AS observed_dates,
  COUNT(*) AS listing_days, COUNTIF(NOT available) AS unavailable_nights,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(NOT available), COUNT(available)), 2) AS unavailable_pct,
  ROUND(AVG(price), 2) AS avg_listed_nightly_price,
  SUM(IF(NOT available, price, 0)) AS listed_value_unavailable_days,
  ROUND(AVG(IF(NOT available, price, 0)), 2) AS unavailable_listed_value_per_observed_day
FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar`
GROUP BY month_start ORDER BY month_start;
