WITH per_home AS (
  SELECT id, COALESCE(NULLIF(LOWER(TRIM(host_response_time)), ''), 'unknown') AS response_group,
    review_scores_value, ROUND(AVG(price), 2) AS mean_price,
    COUNT(available) AS known_days, COUNTIF(NOT available) AS closed_days
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar`
  WHERE room_type = 'Entire home/apt' GROUP BY id, response_group, review_scores_value
)
SELECT response_group, COUNT(*) AS listings, ROUND(AVG(mean_price), 2) AS avg_listing_price,
  ROUND(100 * SAFE_DIVIDE(SUM(closed_days), SUM(known_days)), 2) AS calendar_unavailable_pct,
  COUNT(review_scores_value) AS listings_with_value_score,
  ROUND(AVG(review_scores_value), 2) AS avg_guest_value_score
FROM per_home GROUP BY response_group ORDER BY listings DESC;
