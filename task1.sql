use testtask1;

SELECT DISTINCT
    c.id AS candidate_id,
    c.full_name,
    c.linkedin_url,
    e.vacancy_id,
    v.title AS vacancy_title,
    e.creation_date,
    e.comment_text,
    c.is_friend,
    c.is_pro
FROM
    candidates c
        JOIN
    early_statuses e ON c.id = e.user_uid
        JOIN
    vacancies v ON e.vacancy_id = v.id
WHERE
    e.type_id = 1
        AND e.creation_date BETWEEN '2025-03-01' AND '2025-03-31'
        AND NOT EXISTS( SELECT 
            1
        FROM
            early_statuses e2
        WHERE
            e2.user_uid = e.user_uid
                AND e2.vacancy_id = e.vacancy_id
                AND e2.creation_date > e.creation_date)
        AND NOT EXISTS( SELECT 
            1
        FROM
            resumes r
        WHERE
            c.id = r.candidate_id
                AND e.vacancy_id = r.vacancy_id
                AND r.sent_at IS NOT NULL)
        AND EXISTS( SELECT 
            1
        FROM
            access ac_c
        WHERE
            ac_c.entity_type = 'candidate'
                AND ac_c.entity_id = c.id
                AND ac_c.hr_id = 1
                AND ac_c.right_code = 'Read')
ORDER BY e.creation_date ASC;
                