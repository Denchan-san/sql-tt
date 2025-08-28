use testtask1;

SELECT 
    r.id AS reminder_id,
    r.remdate,
    r.candidate_id,
    c.full_name,
    r.note
FROM reminders r
JOIN candidates c ON r.candidate_id = c.id
JOIN access a 
    ON a.entity_type = 'reminder' 
   AND a.entity_id = r.id 
   AND a.hr_id = 1
   AND a.right_code = 'Read'
WHERE r.remdate >= CURRENT_DATE()
  AND r.remdate <  DATE_ADD(CURRENT_DATE(), INTERVAL 1 DAY)
  AND r.hr_id = 1
ORDER BY r.remdate;
