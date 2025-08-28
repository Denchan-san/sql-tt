USE testtask1;

SELECT
    v.id AS vacancy_id,
    v.title AS vacancy_title,
    '2025-03' AS month,  -- місяць
    COUNT(DISTINCT CASE 
        WHEN e.type_id IN (1,3,4,10,11,12,14,19)
             AND e.creation_date >= '2025-03-01 00:00:00'
             AND e.creation_date <  '2025-04-01 00:00:00'
        THEN e.user_uid 
    END) AS total_candidates,
    SUM(CASE 
        WHEN r.sent_at >= '2025-03-01 00:00:00'
         AND r.sent_at <  '2025-04-01 00:00:00'
        THEN 1 ELSE 0
    END) AS resumes_sent,
    SUM(CASE 
        WHEN e.type_id = 10
         AND e.creation_date >= '2025-03-01 00:00:00'
         AND e.creation_date <  '2025-04-01 00:00:00'
        THEN 1 ELSE 0
    END) AS contracts,
    SUM(CASE 
        WHEN e.type_id = 11
         AND e.creation_date >= '2025-03-01 00:00:00'
         AND e.creation_date <  '2025-04-01 00:00:00'
        THEN 1 ELSE 0
    END) AS rejections,
    SUM(CASE 
        WHEN e.type_id = 2
         AND e.creation_date >= '2025-03-01 00:00:00'
         AND e.creation_date <  '2025-04-01 00:00:00'
        THEN 1 ELSE 0
    END) AS calls,
    SUM(CASE 
        WHEN e.type_id IN (12,14)
         AND e.creation_date >= '2025-03-01 00:00:00'
         AND e.creation_date <  '2025-04-01 00:00:00'
        THEN 1 ELSE 0
    END) AS interviews
FROM vacancies v
LEFT JOIN early_statuses e ON e.vacancy_id = v.id
LEFT JOIN resumes r ON r.vacancy_id = v.id
GROUP BY v.id, v.title
ORDER BY v.id;
