SELECT Patient_id, Surname_p FROM Patient;

--select with filters
SELECT Birth_date_p FROM Patient; WHERE Birth_date_p > '1-1-1999';

-- Join Select
SELECT 
    WING.Wing_id ,
    WING.Wing_name ,
    WARD.Ward_id 
FROM WING
JOIN WARD ON WING.Wing_id = WARD.Wing_id
ORDER BY WING.Wing_id, WARD.Ward_id;


-- Group select
SELECT 
    WING.Wing_name AS "Wing Name",
    COUNT(WARD.Ward_id) AS "Number of Wards"
FROM WING
JOIN WARD ON WING.Wing_id = WARD.Wing_id
GROUP BY WING.Wing_name;

