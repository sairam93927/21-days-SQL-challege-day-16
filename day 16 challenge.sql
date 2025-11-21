select*from patients;
select*from staff;
select*from services_weekly;
select *from staff_schedule;
SELECT p.patient_id,p.name,p.service, sw.patient_satisfaction AS satisfaction_score patients p
JOIN services_weekly sw ON p.service = sw.service WHERE p.service IN (SELECT service FROM services_weekly
GROUP BY service
        HAVING
            SUM(CASE WHEN patients_refused > 0 THEN 1 ELSE 0 END) >= 1)
AND
    sw.patient_satisfaction < (
        SELECT
            AVG(patient_satisfaction)
        FROM
            services_weekly );