CREATE OR REPLACE MODEL `cpsc481project-491404.covid_project.covid_death_rate_model`
OPTIONS(
  model_type = 'LINEAR_REG',
  input_label_cols = ['death_percent_population'],
  data_split_method = 'AUTO_SPLIT'
) AS
SELECT
  people_vaccinated_per_hundred,
  people_fully_vaccinated_per_hundred,
  total_vaccinations_per_hundred,
  confirmed_percent_population,
  case_fatality_rate,
  max_daily_vaccinations_per_million,
  death_percent_population
FROM `cpsc481project-491404.covid_project.ml_training_data`;