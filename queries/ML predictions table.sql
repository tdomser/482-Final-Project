CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.covid_death_predictions` AS
SELECT
  country_name,
  country_code,
  kaggle_iso_code,
  death_percent_population AS actual_death_percent_population,
  predicted_death_percent_population,
  people_vaccinated_per_hundred,
  people_fully_vaccinated_per_hundred,
  total_vaccinations_per_hundred,
  confirmed_percent_population,
  case_fatality_rate,
  max_daily_vaccinations_per_million
FROM ML.PREDICT(
  MODEL `cpsc481project-491404.covid_project.covid_death_rate_model`,
  (
    SELECT
      country_name,
      country_code,
      kaggle_iso_code,
      people_vaccinated_per_hundred,
      people_fully_vaccinated_per_hundred,
      total_vaccinations_per_hundred,
      confirmed_percent_population,
      case_fatality_rate,
      max_daily_vaccinations_per_million,
      death_percent_population
    FROM `cpsc481project-491404.covid_project.ml_training_data`
  )
);