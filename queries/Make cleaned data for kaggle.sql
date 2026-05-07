CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.cleaned_vaccinations` AS
SELECT
  country,
  iso_code,
  DATE(date) AS date,
  SAFE_CAST(total_vaccinations AS FLOAT64) AS total_vaccinations,
  SAFE_CAST(people_vaccinated AS FLOAT64) AS people_vaccinated,
  SAFE_CAST(people_fully_vaccinated AS FLOAT64) AS people_fully_vaccinated,
  SAFE_CAST(daily_vaccinations AS FLOAT64) AS daily_vaccinations,
  SAFE_CAST(total_vaccinations_per_hundred AS FLOAT64) AS total_vaccinations_per_hundred,
  SAFE_CAST(people_vaccinated_per_hundred AS FLOAT64) AS people_vaccinated_per_hundred,
  SAFE_CAST(people_fully_vaccinated_per_hundred AS FLOAT64) AS people_fully_vaccinated_per_hundred,
  SAFE_CAST(daily_vaccinations_per_million AS FLOAT64) AS daily_vaccinations_per_million,
  vaccines,
  source_name
FROM `cpsc481project-491404.covid_project.raw_kaggle_vaccinations`
WHERE iso_code IS NOT NULL
  AND date IS NOT NULL;