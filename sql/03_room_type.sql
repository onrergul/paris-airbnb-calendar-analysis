WITH per_listing AS (
  SELECT room_type, id, COUNT(*) AS days, COUNT(available) AS known_days,
    COUNTIF(NOT available) AS closed_days, COUNT(price) AS priced_days,
    SUM(price) AS price_sum, ROUND(AVG(price), 2) AS listing_mean,
    SUM(IF(NOT available, price, 0)) AS closed_value
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar`
  GROUP BY room_type, id
)
SELECT room_type, COUNT(*) AS listings, SUM(days) AS listing_days,
  ROUND(SAFE_DIVIDE(SUM(price_sum), SUM(priced_days)), 2) AS avg_listed_nightly_price,
  ROUND(100 * SAFE_DIVIDE(SUM(closed_days), SUM(known_days)), 2) AS unavailable_pct,
  SUM(closed_value) AS listed_value_unavailable_days,
  ROUND(SUM(listing_mean), 2) AS sum_of_listing_avg_prices
FROM per_listing GROUP BY room_type ORDER BY listings DESC;
