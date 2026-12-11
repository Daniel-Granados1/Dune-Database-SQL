
 /* 
 DUNE DATABASE PROJECT
 This is the script #3 designated to create Queries */ 
 
 /* Command lines were commented out as necessary; 
 * those that are identical were not commented out,
 * in order to avoid redundancy */

# 1. Political Analysis
#What are we analyzing?
/* - The different political and military organizations.
- Their classification (Great House, Military Force, Organization, etc.).
- Their territorial location.
- Organizations that have no registered home planet.
We use a LEFT JOIN to keep the organizations whose home_planet_id is NULL.
*/

USE dune_database_final; 

# Question: What organizations exist, what type are they, and what is their home planet?

SELECT  /* SELECT: indicates which columns we want to display in the result */ 
    f.fao_id, /* f.fap_id:  Retrieve the identifier for each faction or organization */
    f.name AS faction_name, /* AS faction_name: changes the column name in the resul */
    f.type AS organization_type,
    p.name AS home_planet
FROM FaO f /* f: is an alias, a short name that we will use to refer to that table */
LEFT JOIN Planets p /* JOIN: combines two tables, JOIN allows both pieces of data to be displayed in the same row */ 
    ON f.home_planet_id = p.planet_id /* ON: indicates that we should link records whose planet identifier matches */ 
ORDER BY f.type, f.name; /* ORDER BY and TYPE: Visually group the organizations according to their type */

/* R= 
 This Query identify all registered organizations, categorize them by type, 
and determine their planet of origin while still accounting for those 
organizations whose planet of origin is unknown or unregistered */

#Question: Which conflicts has each faction participated in, and which side were they on?
/* This query makes it possible to identify alliances and oppositions
 */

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
ORDER BY f.name, c.start_year; /*ORDER BY: Sort by faction name, and then by the year the conflicts began */ 

/* R= The query examine the alliances and oppositions among organizations throughout the recorded conflicts.  */


# Question: Which factions have participated in the most conflicts?
 SELECT
    f.name AS faction_name,
    f.type AS organization_type,
    COUNT(cf.conflict_id) AS total_conflicts /* COUNT: is an aggregate function that counts non-null values. */
FROM FaO f
LEFT JOIN Conflict_Factions cf
    ON f.fao_id = cf.fao_id
GROUP BY f.fao_id, f.name, f.type
ORDER BY total_conflicts DESC, f.name; /* ORDER BY and DESC: Sort first by the number of conflicts, from highest to lowest. */

/* R= The query identify the organizations with the highest level of participation in the recorded conflicts */ 

/* 2. Military Analysis
Question: Which characters and organizations took part in each conflict?
Since we have two different tables for participants, we will use UNION ALL to combine them.
Why do we use UNION ALL?
Because we want to combine two result sets:
- Participants that are organizations.
- Participants that are individual characters.
We don't need to remove duplicates, which is why UNION ALL is appropriate.
*/

SELECT
    c.name AS conflict_name,
    'Faction / Organization' AS participant_type, /* Creates a column with fixed text to indicate that the record corresponds to an organization.*/
    f.name AS participant_name,
    cf.side,
    cf.role
FROM Conflicts c
INNER JOIN Conflict_Factions cf
    ON c.conflict_id = cf.conflict_id
INNER JOIN FaO f
    ON cf.fao_id = f.fao_id

UNION ALL /* UNION ALL: combines the results of two SELECT queries */

SELECT
    c.name AS conflict_name,
    'Character' AS participant_type,
    ch.name AS participant_name,
    cc.side,
    cc.role
FROM Conflicts c
INNER JOIN Conflict_Characters cc
    ON c.conflict_id = cc.conflict_id
INNER JOIN Characters ch
    ON cc.character_id = ch.character_id

ORDER BY conflict_name, participant_type, participant_name; /* Order the participants */ 

/* R = A unified list of participating organizations and individuals, 
 * maintaining the distinction between the two types */

#Question: How many conflicts do we have classified as military, political, or religious?
#This query provides a distribution of the conflicts by classification.

SELECT
    conflict_type,
    COUNT(*) AS total_conflicts /* COUNT(*): counts how many records exist in each classification */ 
FROM Conflicts
GROUP BY conflict_type
ORDER BY total_conflicts DESC;

/* R = A breakdown of conflicts according to their classification. */ 

#Question: Which characters appear in the most conflicts?
#This query also includes characters with no recorded conflicts, which will appear with a value of zero.

SELECT
    ch.name AS character_name,
    COUNT(cc.conflict_id) AS total_conflicts
FROM Characters ch
LEFT JOIN Conflict_Characters cc  /* LEFT JOIN: Conecta los personajes con la tabla intermedia de participación en conflictos. */ 
    ON ch.character_id = cc.character_id
GROUP BY ch.character_id, ch.name
ORDER BY total_conflicts DESC, ch.name;

/* R = The query identify which characters have the greatest presence in the recorded conflicts, 
 and we also retain those that have zero instances of participation. */


/* 3.- Territorial Analysis
Now we will study the planets, the available resources, and their relationship with the conflicts.
Question: Which planets have been linked to the most conflicts?
This makes it possible to identify territories that recur in conflicts.
*/

SELECT
    p.name AS planet_name,
    p.climate,
    COUNT(cp.conflict_id) AS total_conflicts /* number of conflicts related to that planet. */ 
FROM Planets p
LEFT JOIN Conflict_Planets cp /* LEFT JOIN: connects the planets using the intermediate table Conflict_Planets. */ 
    ON p.planet_id = cp.planet_id
GROUP BY p.planet_id, p.name, p.climate
ORDER BY total_conflicts DESC, p.name;

/* R = This query identify the territories that appear most frequently in the recorded conflicts. */ 

#Question: Which resources are recorded on each planet?
#You will be able to relate the territorial distribution to the economic availability of resources.

SELECT
    p.name AS planet_name,
    p.climate,
    r.name AS resource_name,
    r.unit,
    r.estimated_unit_price,
    r.currency
FROM Planets p
LEFT JOIN Resources r
    ON p.planet_id = r.planet_id
ORDER BY p.name, r.name; /* First, sort alphabetically by planet; then, sort the resources alphabetically within each planet. */ 

/* R = A list of the planets and their recorded resources, including the units and simulated prices. */ 

#Question: How many resources and conflicts are associated with each planet?
#We use subqueries to prevent the relationships between resources and conflicts from multiplying the records during the JOINs.

SELECT
    p.name AS planet_name,

    (
        SELECT COUNT(*) /* Count all records that meet the condition WHERE */
        FROM Resources r
        WHERE r.planet_id = p.planet_id /* WHRE: condition indicates that we only want to count the resources whose planet_id matches the planet from the main query. */ 
    ) AS total_resources,  

    (
        SELECT COUNT(*)
        FROM Conflict_Planets cp /* This table stores the relationships between planets and conflicts. */ 
        WHERE cp.planet_id = p.planet_id /* Count how many conflicts are related to the current planet. */ 
    ) AS total_conflicts

FROM Planets p
ORDER BY total_conflicts DESC, total_resources DESC;

/* R = A territorial comparison that shows, for each planet, two independent indicators */ 

/* 4. Economic Analysis
This section is especially interesting because we now incorporate simulated prices and resource consumption.
All economic results are expressed in Solari.
Question: What was the estimated economic cost of each conflict?
This will be one of the main queries of your project.

The formula used is:

[Total Cost = Quantity Used x Unit Cost]

If a conflict uses several resources, we add up all of their costs.
*/

SELECT
    c.name AS conflict_name,

    COALESCE( /* COALESCE returns the first value that is not NULL.*/
        SUM(cr.quantity_used * cr.unit_cost), /* retrieve the name of the conflict and assign the alias to it, And Add up the associated costs*/ 
        0
    ) AS total_cost,

    'Solari' AS currency

FROM Conflicts c /* c is its alias. */
LEFT JOIN Conflict_Resources cr
    ON c.conflict_id = cr.conflict_id /* The condition relates the conflict identifier from both tables. */ 

GROUP BY c.conflict_id, c.name
ORDER BY total_cost DESC;

/* R = compare the simulated economic cost of each conflict and identify which 
 * ones represent the highest total expenditure.*/

#Question: Which resources account for the highest economic spending across all conflicts?
#With this, you can identify which resources represent the greatest economic investment.

SELECT
    r.name AS resource_name,
    r.unit, /* It shows its unit of measurement. */

    SUM(cr.quantity_used) AS total_quantity_used, /* Sum the quantities of each resource used across all conflicts. */

    SUM(cr.quantity_used * cr.unit_cost) /* Calculate the total cumulative expenditure for each resource.*/
        AS total_expenditure,

    'Solari' AS currency

FROM Resources r
INNER JOIN Conflict_Resources cr /* INNER JOIN: analyze the resources that have at least one recorded participation in a conflict.*/
    ON r.resource_id = cr.resource_id

GROUP BY r.resource_id, r.name, r.unit
ORDER BY total_expenditure DESC;

/* R  =  We identify the resources that generate the highest cumulative economic expenditure across the set of recorded conflicts. */ 

#Question: How much did each resource used in each conflict cost?
#This query is useful for generating detailed reports and later exporting the results to Excel.

SELECT
    c.name AS conflict_name, 
    r.name AS resource_name,
    cr.quantity_used,
    r.unit,
    cr.unit_cost,

    (cr.quantity_used * cr.unit_cost) /* This multiply the quantity used by the unit cost.*/
        AS total_cost,

    cr.purpose /* It shows the purpose of the resource within the conflict.*/

FROM Conflict_Resources cr

INNER JOIN Conflicts c /* Connect the resource utilization records to the Conflicts table. */
    ON cr.conflict_id = c.conflict_id

INNER JOIN Resources r /* Connect the records to the Resources table. */
    ON cr.resource_id = r.resource_id

ORDER BY c.name, total_cost DESC;

/* R = A cost breakdown by conflict and resource that can be exported to Excel to generate reports, tables, or charts. */ 


