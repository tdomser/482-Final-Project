CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.ml_training_data` AS
SELECT
  country_name,
  iso_code,
  date,

  people_vaccinated_per_hundred,
  people_fully_vaccinated_per_hundred,
  confirmed_percent_population,
  case_fatality_rate,
  daily_vaccinations_per_million,
  new_confirmed,

  death_percent_population
FROM `cpsc481project-491404.covid_project.covid_vaccine_analysis`
WHERE people_vaccinated_per_hundred IS NOT NULL
  AND people_fully_vaccinated_per_hundred IS NOT NULL
  AND confirmed_percent_population IS NOT NULL
  AND case_fatality_rate IS NOT NULL
  AND daily_vaccinations_per_million IS NOT NULL
  AND new_confirmed IS NOT NULL
  AND death_percent_population IS NOT NULL;