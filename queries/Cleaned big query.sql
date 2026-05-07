CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.covid_cases_cleaned` AS
SELECT
  date,
  country_name,
  country_code AS iso_code,
  population,
  cumulative_confirmed,
  cumulative_deceased,
  new_confirmed,
  new_deceased
FROM `bigquery-public-data.covid19_open_data.covid19_open_data`
WHERE aggregation_level = 0
  AND country_code IS NOT NULL
  AND date IS NOT NULL
  AND population IS NOT NULL;