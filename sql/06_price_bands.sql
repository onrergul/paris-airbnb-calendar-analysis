WITH per_home AS (
  SELECT id, AVG(price) AS mean_price, COUNT(available) AS known_days,
    COUNTIF(NOT available) AS closed_days
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar`
  WHERE room_type = 'Entire home/apt' GROUP BY id
),
banded AS (
  SELECT *, CASE WHEN mean_price < 75 THEN 'Under 75'
    WHEN mean_price < 100 THEN '75 to <100' WHEN mean_price < 125 THEN '100 to <125'
    WHEN mean_price < 150 THEN '125 to <150' WHEN mean_price < 200 THEN '150 to <200'
    ELSE '200+' END AS price_band
  FROM per_home WHERE mean_price IS NOT NULL
)
SELECT price_band, COUNT(*) AS listings, ROUND(AVG(mean_price), 2) AS avg_listing_price,
  ROUND(100 * SAFE_DIVIDE(SUM(closed_days), SUM(known_days)), 2) AS unavailable_pct
FROM banded GROUP BY price_band ORDER BY MIN(mean_price);
