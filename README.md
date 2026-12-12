# Paris Airbnb Calendar Analysis

How did asking prices and calendar availability vary across 500 Paris listings between 9 September 2022 and 31 January 2023? This BigQuery SQL project examines 72,101 listing-days. Each observation represents one listing on one date.

## Findings

| Business question | Result |
| --- | --- |
| How often were listings unavailable? | 54,565 of 72,101 listing-days were unavailable (75.68%). The average nightly asking price across all observed days was 158.02. |
| Was there a weekend premium? | Comparing weekdays and weekends within each listing, then giving each listing equal weight, the mean weekend price was 159.11 versus 157.58 on weekdays. Calendar unavailability differed by 0.32 percentage points (75.91% versus 75.59%). |
| How did the calendar change over time? | Between October and January, two full months with 15,500 listing-days each, unavailability fell from 86.37% to 62.00%. The average asking price moved from 157.85 to 159.35. September covers only 9–30 September. |
| How did room types differ? | Entire homes accounted for 450 listings and averaged 165.98 per listing-day. The 49 private rooms averaged 87.39. The single shared room averaged 41.44. |
| Which price bands had the highest unavailability? | Among entire homes, the highest rate was 84.57% for the 97 listings averaging 75 to under 100 per night. The rate was 68.28% for the 94 listings averaging 200 or more. These comparisons describe different properties. |
| How did host response groups compare? | Among entire homes, the 189 listings in the fastest response group had 79.29% unavailability. Mean guest value scores were 4.68–4.69 across the three faster groups and 4.22 for the 21 listings in the slowest group. |
| How concentrated was the listed value of unavailable nights? | The top 50 listings accounted for 29.13% of the total. The cumulative share first exceeded half at 122 listings (24.4% of listings, 50.11% of value). |

## Data and metric definitions

Workintech provided the listing and calendar data for this course assignment. The analysis uses the `listing` and `calendar` tables in BigQuery. The weather and event tables were generated in SQL for the analysis. Prices are reported in the source units because the currency has not been verified.

| Table | Role |
| --- | --- |
| listing | Listing attributes. The schema contains id (INTEGER), room_type (STRING), host_response_time (STRING), and review_scores_value (FLOAT). All four fields are nullable. |
| calendar | Daily listing records. The SQL uses listing_id, date, price, and available. |
| weather_daily, events_daily | Simulated context tables. Their generators use random draws and can produce different values on each run. They demonstrate date-based joins. |
| fact_airbnb_daily_enriched | Daily calendar records joined to listing attributes and daily context. |
| listing_feature_base | One row per listing, including observed calendar coverage, price summaries, and unavailable-day metrics. |
| listing_success_score | A rule-based composite score built from listing features using analyst-selected weights. |

Calendar unavailability counts days with available = FALSE. A closed calendar date may represent a reservation or a host block. Transaction data would be needed to establish actual bookings and paid revenue.

Summing asking prices over all listing-days yields 11,393,403. Summing over unavailable days yields 8,060,720. Dividing the latter by the observed listing-days gives 111.7976. Averaging the stored per-listing rates gives 111.8131 because that calculation gives every listing equal weight and uses rounded listing-level values.

## Validation

The daily table contains 500 distinct listings, no missing listing/date keys, no duplicate listing/date pairs, and no missing availability or price values. Each listing has 144 or 145 observed days. Aggregating to listing level preserves both the 72,101 observed days and the 8,060,720 unavailable-night listed value.

## Run the SQL in BigQuery

Use the Workintech listing and calendar tables with one row per listing and one row per listing/date respectively. The calendar requires listing_id, date, price and available. Replace `YOUR_PROJECT.YOUR_DATASET` in the queries with your dataset path. Run the numbered files in order. File 00 creates or replaces a view called portfolio_calendar. The remaining queries read the view. These portfolio queries derive the reported metrics from the two input tables. The simulated weather and event tables are optional context from the original assignment.

- [00_calendar_view.sql](sql/00_calendar_view.sql)
- [01_calendar_quality.sql](sql/01_calendar_quality.sql)
- [02_listing_aggregation.sql](sql/02_listing_aggregation.sql)
- [03_room_type.sql](sql/03_room_type.sql)
- [04_weekend.sql](sql/04_weekend.sql)
- [05_monthly.sql](sql/05_monthly.sql)
- [06_price_bands.sql](sql/06_price_bands.sql)
- [07_host_response.sql](sql/07_host_response.sql)
- [08_concentration.sql](sql/08_concentration.sql)

## Dashboard & Presentation

### Interactive Dashboard | Looker Studio

Explore calendar availability, nightly asking prices, monthly trends,
host response times, and listing segments across 500 Paris Airbnb listings.

- [View the Interactive Dashboard](https://datastudio.google.com/s/isMlrrzRRAM)
- [Download the Dashboard (PDF)](dashboard/airbnb-paris-dashboard-en.pdf)

### Case Study Presentation

- [Download the Case Study (PowerPoint)](presentation/airbnb-paris-calendar-analysis-en.pptx)

---

Analysis by Onur Ergül.
