WITH per_listing AS (
  SELECT id, SUM(IF(NOT available, price, 0)) AS listed_value
  FROM `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar` GROUP BY id
),
ranked AS (
  SELECT *,
    ROW_NUMBER() OVER (ORDER BY listed_value DESC, id) AS value_rank,
    SUM(listed_value) OVER (ORDER BY listed_value DESC, id
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_value,
    SUM(listed_value) OVER () AS total_value, COUNT(*) OVER () AS total_listings
  FROM per_listing
),
milestones AS (
  SELECT *, MIN(IF(cumulative_value >= 0.5 * total_value, value_rank, NULL)) OVER () AS half_rank
  FROM ranked
)
SELECT value_rank AS listings_in_group, ROUND(100 * value_rank / total_listings, 2) AS pct_of_listings,
  cumulative_value, total_value, ROUND(100 * SAFE_DIVIDE(cumulative_value, total_value), 2) AS value_share_pct
FROM milestones
WHERE value_rank = CEIL(0.1 * total_listings) OR value_rank = half_rank ORDER BY value_rank;
