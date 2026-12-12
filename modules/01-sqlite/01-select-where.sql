-- Return the callsign and grade of all crew members
-- who are currently reserve.

SELECT callsign, grade
FROM crew
WHERE status == "reserve";


-- Return the callsign and grade of all crew members who have the grade cadet and are currently reserve.
SELECT callsign, grade
FROM crew
WHERE grade == "cadet"
AND status == "reserve";

-- Return the callsign and grade of all crew members who are currently reserve.
SELECT callsign, grade
FROM crew
WHERE status == "reserve";

-- Return the callsign and grade of all crew members who have the grade officer.
SELECT callsign, grade
FROM crew
WHERE  grade == "officer";

-- Return the callsign and grade of all crew members who carry more than 600 cumulative mission hours.
SELECT callsign, grade
FROM crew
WHERE  mission_hours >= 600;

-- Return the callsign and grade of all crew members who have the grade technician and are currently reserve.
SELECT callsign, grade
FROM crew
WHERE grade == "technician"
AND status == "reserve";

-- Return the callsign and grade of all crew members who are currently active.
SELECT callsign, grade
FROM crew
WHERE  status == "active";

-- Return the callsign and grade of all crew members who have no uptime figure recorded.
SELECT callsign, grade
FROM crew
WHERE uptime_pct IS null;

-- Return the callsign and grade of all crew members who have the grade technician and are currently active.
SELECT callsign, grade
FROM crew
WHERE grade == "technician"
AND status == "active";

-- Return the callsign and grade of all crew members who have the grade officer and are currently active.
SELECT callsign, grade
FROM crew
WHERE grade == "officer"
AND status == "active";

-- Return the callsign and grade of all crew members who have the grade technician.
SELECT callsign, grade
FROM crew
WHERE grade == "technician";
