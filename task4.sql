use testtask1;

UPDATE skill_variants sv
        JOIN
    (SELECT 
        cs.variant_id, COUNT(DISTINCT cs.candidate_id) AS cnt
    FROM
        candidate_skills cs
    GROUP BY cs.variant_id) t ON sv.id = t.variant_id 
SET 
    sv.cnt = t.cnt;

select * from skill_variants;