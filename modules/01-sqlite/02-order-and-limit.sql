-- List the 7 crew members with the highest cumulative mission hours.
-- No two crew tie at that cut-off, so the 7 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours DESC
LIMIT 7;

-- List the 4 crew members with the highest cumulative mission hours.
-- No two crew tie at that cut-off, so the 4 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours DESC
LIMIT 4;

-- List the 4 crew members with the lowest cumulative mission hours.
-- No two crew tie at that cut-off, so the 4 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours ASC
LIMIT 4;

-- List the 6 crew members with the lowest reported incidents.
-- No two crew tie at that cut-off, so the 6 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, incident_count
FROM crew
ORDER BY incident_count ASC
LIMIT 6;

-- List the 8 crew members with the highest cumulative mission hours.
-- No two crew tie at that cut-off, so the 8 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours DESC
LIMIT 8;

-- List the 4 crew members with the highest reported incidents.
-- No two crew tie at that cut-off, so the 4 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, incident_count
FROM crew
ORDER BY incident_count DESC
LIMIT 4;

-- List the 5 crew members with the lowest cumulative mission hours.
-- No two crew tie at that cut-off, so the 5 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours ASC
LIMIT 5;


-- List the 8 crew members with the lowest cumulative mission hours.
-- No two crew tie at that cut-off, so the 8 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours ASC
LIMIT 8;

-- List the 7 crew members with the lowest cumulative mission hours.
-- No two crew tie at that cut-off, so the 7 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours ASC
LIMIT 7;


-- List the 6 crew members with the lowest cumulative mission hours.
-- No two crew tie at that cut-off, so the 6 are not in doubt.
-- Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours ASC
LIMIT 6;
