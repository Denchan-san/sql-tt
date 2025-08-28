CREATE TEMPORARY TABLE IF NOT EXISTS kpi_table (
    day_date DATE,
    hr_id INT,
    leads_created INT,
    statuses_added INT,
    resumes_prepared INT,
    resumes_sent INT,
    calls_made INT,
    contracts_signed INT
);

use testtask1;

INSERT INTO kpi_table (day_date, hr_id, leads_created, statuses_added, resumes_prepared, resumes_sent, calls_made, contracts_signed)
SELECT
    DATE(UTC_TIMESTAMP() - INTERVAL 1 DAY) AS day_date,
    u.id AS hr_id,
    COALESCE(SUM(CASE WHEN e.type_id = 1 THEN 1 ELSE 0 END),0) AS leads_created,
    COALESCE(SUM(CASE WHEN e.type_id <> 1 THEN 1 ELSE 0 END),0) AS statuses_added,
    COALESCE(SUM(CASE WHEN e.type_id = 3 THEN 1 ELSE 0 END),0) AS resumes_prepared,
    COALESCE(SUM(CASE WHEN e.type_id = 2 THEN 1 ELSE 0 END),0) AS calls_made,
    COALESCE(SUM(CASE WHEN e.type_id = 10 THEN 1 ELSE 0 END),0) AS contracts_signed,
    COALESCE((
        SELECT COUNT(*)
        FROM resumes r
        WHERE r.sent_at >= DATE(UTC_TIMESTAMP() - INTERVAL 1 DAY)
          AND r.sent_at < DATE(UTC_TIMESTAMP())
          AND r.sent_by = u.id
    ),0) AS resumes_sent
FROM aspnetusers u
LEFT JOIN early_statuses e
    ON e.created_by = u.id
   AND e.creation_date >= DATE(UTC_TIMESTAMP() - INTERVAL 1 DAY)
   AND e.creation_date < DATE(UTC_TIMESTAMP())
GROUP BY u.id;

select * from kpi_table;