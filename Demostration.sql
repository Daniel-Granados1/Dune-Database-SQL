

-
/* 
 * Queries for Video demostration
 */

/*fao participations*/

/* Question: Which conflicts has each faction taken part in, and which side were they on?

 * This query makes it possible to identify alliances and oppositions.

For example, you can study the involvement of House Atreides, House Harkonnen,
 and House Corrino in different conflicts. */ 
USE dune_database_final;

SELECT
    f.name AS faction_name,
    c.name AS conflict_name,
    cf.side,
    cf.role,
    c.start_year
FROM FaO f
INNER JOIN Conflict_Factions cf /* INNER JOIN: connects with Conflict_Factions */
    ON f.fao_id = cf.fao_id  /* ON: Links each faction to its recorded participations */
INNER JOIN Conflicts c /*INNER JOIN: connects the intermediate table with Conflicts */
    ON cf.conflict_id = c.conflict_id
ORDER BY f.name, c.start_year;


/* Military */
/* Question: How many conflicts do we have classified as military, political, or religious? */ 
#This query returns a distribution of the conflicts according to their classification.
/*Type of conflicts */
SELECT
    conflict_type,
    COUNT(*) AS total_conflicts /* COUNT(*): counts how many records exist in each classification */ 
FROM Conflicts
GROUP BY conflict_type
ORDER BY total_conflicts DESC;

/* changes type of conflicts*/ 
USE dune_database_final;

UPDATE Conflicts
SET conflict_type = 'Political'
WHERE conflict_type IN (
    'Military and Political',
    'Political and Military'
);

UPDATE Conflicts
SET conflict_type = 'Religious'
WHERE conflict_type = 'Military and Religious';

/* Query demostration*/ 

SELECT
    c.name AS character_name,
    COUNT(DISTINCT cf.conflict_id) AS total_conflicts,
    COALESCE(
        SUM(cr.quantity_used * cr.unit_cost),
        0
    ) AS accumulated_cost_solari
FROM Characters c
INNER JOIN Conflict_Characters cc
    ON c.character_id = cc.character_id
INNER JOIN Conflicts cf
    ON cc.conflict_id = cf.conflict_id
LEFT JOIN Conflict_Resources cr
    ON cf.conflict_id = cr.conflict_id
WHERE c.name = 'Paul Atreides'
GROUP BY c.character_id, c.name;
/* Insert a new character */

insert into characters
	(name, birth_year, home_planet_id, fao_id)
select 
'Leto Atreides II' ,
10110,
p.planet_id, 
f.fao_id
from Planets p 
cross join FaO f
where p.name = 'Caladan' 
	and f.name = 'House Atreides';


/* Verify*/ 

SELECT * FROM Characters;

