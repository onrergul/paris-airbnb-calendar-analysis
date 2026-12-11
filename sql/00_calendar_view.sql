-- Run once in a project where you can create views.
CREATE OR REPLACE VIEW `YOUR_PROJECT.YOUR_DATASET.portfolio_calendar` AS
SELECT
  CAST(c.listing_id AS INT64) AS id,
  CAST(c.date AS DATE) AS date,
  CAST(REGEXP_REPLACE(CAST(c.price AS STRING), r'[$,]', '') AS FLOAT64) AS price,
  SAFE_CAST(CAST(c.available AS STRING) AS BOOL) AS available,
  EXTRACT(DAYOFWEEK FROM CAST(c.date AS DATE)) IN (1,7) AS weekend,
  l.room_type,
  l.host_response_time,
  l.review_scores_value
FROM `YOUR_PROJECT.YOUR_DATASET.calendar` AS c
LEFT JOIN `YOUR_PROJECT.YOUR_DATASET.listing` AS l ON CAST(c.listing_id AS INT64) = l.id
WHERE c.date IS NOT NULL;
