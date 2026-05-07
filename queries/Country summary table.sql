CREATE OR REPLACE TABLE `cpsc481project-491404.covid_project.country_summary` AS
SELECT
  country_name,
  iso_code,
  MAX(date) AS latest_date,
  MAX(population) AS population,
  MAX(cumulative_confirmed) AS total_confirmed,
  MAX(cumulative_deceased) AS total_deaths,
  MAX(people_vaccinated_per_hundred) AS people_vaccinated_per_hundred,
  MAX(people_fully_vaccinated_per_hundred) AS people_fully_vaccinated_per_hundred,
  MAX(confirmed_percent_population) AS confirmed_percent_population,
  MAX(death_percent_population) AS death_percent_population,
  MAX(case_fatality_rate) AS case_fatality_rate
FROM `cpsc481project-491404.covid_project.covid_vaccine_analysis`
GROUP BY country_name, iso_code;