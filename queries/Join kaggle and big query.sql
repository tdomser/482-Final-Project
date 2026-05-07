CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.covid_vaccine_analysis` AS
SELECT
  c.date,
  c.country_name,
  c.iso_code,
  c.population,

  c.cumulative_confirmed,
  c.cumulative_deceased,
  c.new_confirmed,
  c.new_deceased,

  v.total_vaccinations,
  v.people_vaccinated,
  v.people_fully_vaccinated,
  v.daily_vaccinations,
  v.total_vaccinations_per_hundred,
  v.people_vaccinated_per_hundred,
  v.people_fully_vaccinated_per_hundred,
  v.daily_vaccinations_per_million,
  v.vaccines,

  SAFE_DIVIDE(c.cumulative_confirmed, c.population) * 100 AS confirmed_percent_population,
  SAFE_DIVIDE(c.cumulative_deceased, c.population) * 100 AS death_percent_population,
  SAFE_DIVIDE(c.cumulative_deceased, c.cumulative_confirmed) * 100 AS case_fatality_rate

FROM `cpsc481project-491404.covid_project.covid_cases_cleaned` c
JOIN `cpsc481project-491404.covid_project.cleaned_vaccinations` v
  ON c.iso_code = v.iso_code
 AND c.date = v.date
WHERE c.cumulative_confirmed IS NOT NULL
  AND c.cumulative_deceased IS NOT NULL;