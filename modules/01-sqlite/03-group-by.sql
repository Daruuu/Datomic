-- For each deck, compute the number of crew members,
-- keeping only the decks that hold at least 10 of the crew you counted.
-- Return exactly two columns, in this order: the deck name and the value.

select *from crew;

-- For each module, compute the highest incident count.
-- Return exactly two columns, in this order: the module name and the value.

select module.name, MAX(crew.incident_count)
FROM crew
JOIN module ON module.id = crew.module_id
GROUP BY module.id, module.name;
