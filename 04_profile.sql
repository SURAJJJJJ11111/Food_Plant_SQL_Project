SELECT count(*) FROM src.batch;
SELECT count(*) FROM src.quality;
SELECT unit,count(*) FROM src.batch GROUP BY unit;
SELECT shift,count(*) FILTER(WHERE moisture IS NULL) AS missing FROM src.batch JOIN src.quality ON id=batch_id GROUP BY shift;
SELECT recorded_at::date-production_date AS delay_days,count(*) FROM src.batch JOIN src.quality ON id=batch_id GROUP BY 1;
SELECT * FROM mart.audit ORDER BY run_at DESC;
