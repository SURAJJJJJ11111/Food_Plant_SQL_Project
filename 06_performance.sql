CREATE MATERIALIZED VIEW IF NOT EXISTS mart.monthly AS SELECT date_trunc('month',date_key)::date AS month_start,sum(input_kg) AS input_kg,sum(output_kg) AS output_kg,count(rejected) AS tested,count(*) FILTER(WHERE rejected) AS rejected FROM mart.fact GROUP BY 1;
REFRESH MATERIALIZED VIEW mart.monthly;
EXPLAIN (ANALYZE, BUFFERS) SELECT date_trunc('month',date_key)::date,sum(input_kg),sum(output_kg),count(rejected),count(*) FILTER(WHERE rejected) FROM mart.fact GROUP BY 1;
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM mart.monthly;
