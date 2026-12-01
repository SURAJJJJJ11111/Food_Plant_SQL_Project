-- Query 1: yield by date_trunc('month',date_key)::date
WITH a AS (SELECT date_trunc('month',date_key)::date AS group_key, 100*sum(output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 2: waste by date_trunc('month',date_key)::date
WITH a AS (SELECT date_trunc('month',date_key)::date AS group_key, 100*sum(input_kg-output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 3: rejection by date_trunc('month',date_key)::date
WITH a AS (SELECT date_trunc('month',date_key)::date AS group_key, 100.0*count(*) FILTER(WHERE rejected)/nullif(count(rejected),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 4: yield by location_sk
WITH a AS (SELECT location_sk AS group_key, 100*sum(output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 5: waste by location_sk
WITH a AS (SELECT location_sk AS group_key, 100*sum(input_kg-output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 6: rejection by location_sk
WITH a AS (SELECT location_sk AS group_key, 100.0*count(*) FILTER(WHERE rejected)/nullif(count(rejected),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 7: yield by material_sk
WITH a AS (SELECT material_sk AS group_key, 100*sum(output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 8: waste by material_sk
WITH a AS (SELECT material_sk AS group_key, 100*sum(input_kg-output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 9: rejection by material_sk
WITH a AS (SELECT material_sk AS group_key, 100.0*count(*) FILTER(WHERE rejected)/nullif(count(rejected),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 10: yield by machine_sk
WITH a AS (SELECT machine_sk AS group_key, 100*sum(output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 11: waste by machine_sk
WITH a AS (SELECT machine_sk AS group_key, 100*sum(input_kg-output_kg)/nullif(sum(input_kg),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;

-- Query 12: rejection by machine_sk
WITH a AS (SELECT machine_sk AS group_key, 100.0*count(*) FILTER(WHERE rejected)/nullif(count(rejected),0) AS metric FROM mart.fact GROUP BY 1) SELECT *, dense_rank() OVER(ORDER BY metric DESC NULLS LAST) AS ranking, metric-lag(metric) OVER(ORDER BY group_key) AS change_from_previous_group FROM a ORDER BY group_key;