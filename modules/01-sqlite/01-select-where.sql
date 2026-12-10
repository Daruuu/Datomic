-- Return the callsign and grade of all crew members
-- who are currently reserve.

SELECT callsign, grade
FROM crew
WHERE status == "reserve";


-- Return the callsign and grade of all crew members
-- who have the grade cadet and are currently reserve.