-- List the 7 crew members with the highest cumulative mission hours.
-- No two crew tie at that cut-off, so the 7 are not in doubt. Return exactly two columns, in this order: the callsign and the value.

SELECT callsign, mission_hours
FROM crew
ORDER BY mission_hours DESC
LIMIT 7;
