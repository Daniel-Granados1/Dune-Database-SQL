/*Dune project 
DUNE DATABASE PROJECT

This is the script #2 designated to insert 
the data of the tables 
All economic prices and conflict resource quantities are simulated values expressed in Solari (Currency in the books)

This database stores information about:
- Planets
- Houses and factions
- Characters
- Resources
- Conflicts
*/
/* This script should be executed only once. If any data needs to be changed, verify it before insertion; 
 * if modifications are required, use separate scripts containing the appropriate queries.*/

/* Command lines were commented out as necessary; 
 * those that are identical were not commented out,
 * in order to avoid redundancy */

USE dune_database_final; /* Indicates to MySQL which database we want to use. */

/* 1. PLANETS */

INSERT INTO Planets /*Insert data INTO "table" this case Planets */ 
(name, climate, main_resource) /* VALUES that are going to be inserted*/ 
VALUES
('Arrakis', 'Arid desert', 'Spice Melange'),
('Caladan', 'Oceanic, temperate', 'Water'),
('Giedi Prime', 'Polluted, industrial', 'Industrial minerals'),
('Kaitain', 'Temperate', 'Agricultural products'),
('Salusa Secundus', 'Harsh, arid', 'Military resources'),
('Ix', 'Temperate', 'Advanced technology'),
('Tleilax', 'Arid', 'Biological technology'),
('Wallach IX', 'Temperate', 'Bene Gesserit Knowledge'),
('Corrin', 'Temperate', 'Strategic military location'),
('Lankiveil', 'Cold', 'Whale fur'),
('Richese', 'Temperate', 'Advanced manufacturing'),
('Junction', 'Unknown', 'Interstellar transportation'),
('Ginaz', 'Temperate', 'Swordsmanship training'),
('Grumman', 'Unknown', 'Military resources'); /*This is a BULK INSERT bucause we insert multiple records using a single INSERT statement.*/

/* 2. FaO: FACTIONS AND ORGANIZATIONS */ 

INSERT INTO FaO
(name, home_planet_id, motto, type)
VALUES
('House Atreides',
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),  /* Indicate to MySQL to retrieve the planet's identifier*/ 
 'Here I am, here I remain', 'Great House'), /*WHERE establishes a condition: we only want the planet whose name is Caladan */ 

('House Harkonnen',
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 'Power through fear', 'Great House'),

('House Corrino',
 (SELECT planet_id FROM Planets WHERE name = 'Kaitain'),
 'Rule through strength', 'Imperial House'),

('House Vernius',
 (SELECT planet_id FROM Planets WHERE name = 'Ix'),
 'Knowledge is power', 'Great House'),

('House Richese',
 (SELECT planet_id FROM Planets WHERE name = 'Richese'),
 'Ingenuity above all', 'Great House'),

('Fremen',
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'The desert is our home', 'People'),

('Sardaukar',
 (SELECT planet_id FROM Planets WHERE name = 'Salusa Secundus'),
 'Strength through suffering', 'Military Force'),

('Bene Gesserit',
 (SELECT planet_id FROM Planets WHERE name = 'Wallach IX'),
 'Through discipline, we endure', 'Religious Order'),

('Spacing Guild',
 (SELECT planet_id FROM Planets WHERE name = 'Junction'),
 'The universe must flow', 'Organization'),

('CHOAM',
 (SELECT planet_id FROM Planets WHERE name = 'Kaitain'),
 'Commerce sustains the Imperium', 'Corporation'),

('Mentat Order',
 NULL, 'Logic above emotion', 'Organization'), /* NULL means that we don´t  have a recorded value for home_planet_id */ 

('Tleilaxu',
 (SELECT planet_id FROM Planets WHERE name = 'Tleilax'),
 'Secrets are our strength', 'People'),

('Fish Speakers',
 NULL, 'Serve the God Emperor', 'Military Force'),

('Ixians',
 (SELECT planet_id FROM Planets WHERE name = 'Ix'),
 'Innovation shapes the future', 'People'),

('Suk School',
 NULL, 'The body is sacred', 'Medical Order'),

('Ginaz Swordmasters',
 (SELECT planet_id FROM Planets WHERE name = 'Ginaz'),
 'Mastery through discipline', 'Military Order'),

('House Fenring',
 (SELECT planet_id FROM Planets WHERE name = 'Kaitain'),
 'Subtlety is strength', 'Great House'),

('House Moritani',
 (SELECT planet_id FROM Planets WHERE name = 'Grumman'),
 'Victory through strategy', 'Great House'),

('League of Nobles',
 NULL, NULL, 'Political Organization'),/* second NULL means that we don´t  have a recorded value for motto */

('Thinking Machines',
 NULL, NULL, 'Artificial Intelligence');

/* 3. CHARACTERS */

INSERT INTO Characters
(name, birth_year, home_planet_id, fao_id)
VALUES
('Paul Atreides', 10175,
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'), /* home_planet_id links the character to a planet */ 
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')), /* fao_id links the character to a faction or organization */ 
                                                          /* Both are foreign keys.*/ 
 
('Leto Atreides I', 10140,
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')),

('Lady Jessica', 10154,
 (SELECT planet_id FROM Planets WHERE name = 'Wallach IX'),
 (SELECT fao_id FROM FaO WHERE name = 'Bene Gesserit')),

('Alia Atreides', 10191,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')),

('Duncan Idaho', 10158,
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')),

('Gurney Halleck', NULL,  /* NULL field allows for a piece of data to be unavailable */ 
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')),

('Thufir Hawat', NULL,
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),
 (SELECT fao_id FROM FaO WHERE name = 'House Atreides')),

('Vladimir Harkonnen', NULL,
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen')),

('Feyd-Rautha Harkonnen', 10174,
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen')),

('Glossu Rabban', 10132,
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen')),

('Shaddam Corrino IV', 10134,
 (SELECT planet_id FROM Planets WHERE name = 'Kaitain'),
 (SELECT fao_id FROM FaO WHERE name = 'House Corrino')),

('Princess Irulan', 10176,
 (SELECT planet_id FROM Planets WHERE name = 'Kaitain'),
 (SELECT fao_id FROM FaO WHERE name = 'House Corrino')),

('Chani', 10175,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 (SELECT fao_id FROM FaO WHERE name = 'Fremen')),

('Stilgar', NULL,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 (SELECT fao_id FROM FaO WHERE name = 'Fremen')),

('Liet-Kynes', 10156,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 (SELECT fao_id FROM FaO WHERE name = 'Fremen'));

/* 4. RESOURCES */
/* Prices are simulated and expressed in Solari */

INSERT INTO Resources
(name, description, planet_id, unit, estimated_unit_price,
 currency, price_status)
VALUES
('Spice Melange',
 'Substance that extends life and enables prescience',
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'), /* The subquery allows us to associate Spice Melange with Arrakis using planet_id.*/ 
 'kg', 25000.00, 'Solari', 'SIMULATED'),

('Sandworms',
 'Giant organisms associated with spice production',
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'unit', 150000.00, 'Solari', 'SIMULATED'),

('Agricultural Products',
 'Crops and food production',
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),
 'ton', 1200.00, 'Solari', 'SIMULATED'),

('Ocean Resources',
 'Marine resources and fishing',
 (SELECT planet_id FROM Planets WHERE name = 'Caladan'),
 'ton', 2500.00, 'Solari', 'SIMULATED'),

('Industrial Minerals',
 'Raw materials for industrial production',
 (SELECT planet_id FROM Planets WHERE name = 'Giedi Prime'),
 'ton', 4000.00, 'Solari', 'SIMULATED'),

('Advanced Machinery',
 'High-tech manufacturing',
 (SELECT planet_id FROM Planets WHERE name = 'Ix'),
 'unit', 18000.00, 'Solari', 'SIMULATED'),

('Genetic Technology',
 'Biological manipulation and genetic engineering',
 (SELECT planet_id FROM Planets WHERE name = 'Tleilax'),
 'batch', 75000.00, 'Solari', 'SIMULATED'),

('Military Training',
 'Sardaukar military training',
 (SELECT planet_id FROM Planets WHERE name = 'Salusa Secundus'),
 'training hour', 500.00, 'Solari', 'SIMULATED'),

('Whale Fur',
 'Valuable biological and commercial resource',
 (SELECT planet_id FROM Planets WHERE name = 'Lankiveil'),
 'bale', 8000.00, 'Solari', 'SIMULATED');


/* 5. CONFLICTS */

INSERT INTO Conflicts
(conflict_id, name, start_year, conflict_type, description)
VALUES
(1, 'Battle of Corrin', -88, 'Military', /* We assign values ​​from 1 to 6 to manage the conflict identifiers, INT allows to stores negative numbers "-88": recorded start year */ 
 'Battle that ended the thinking machines dominance and established the Corrino Imperium.'),

(2, 'War of Assassins', 10187, 'Political and Military',
 'Conflict involving House Atreides and House Moritani.'),

(3, 'Battle of Arrakeen', 10191, 'Military',
 'Harkonnen and Imperial forces attack House Atreides.'),

(4, 'Fremen Revolt', 10191, 'Military and Political',
 'Fremen resistance against Harkonnen occupation.'),

(5, 'Battle of Arrakeen (Paul''s Uprising)', 10193,
 'Military and Political',
 'Paul Atreides defeats the Imperial and Harkonnen forces.'),

(6, 'Fremen Jihad', 10196, 'Military and Religious',
 'Religious and military expansion following Paul''s rise to power.');

/* 6. CONFLICT_PLANETS */

INSERT INTO Conflict_Planets  /* We are creating a relationship between two records that already exist */
(conflict_id, planet_id, location_role, notes) /* The intermediate table stores the identifiers from both tables and adds information specific to the relationship, such as location_role and notes*/ 
VALUES
(1,
 (SELECT planet_id FROM Planets WHERE name = 'Corrin'),
 'Main battlefield',
 'Planet associated with the Battle of Corrin.'),

(2,
 (SELECT planet_id FROM Planets WHERE name = 'Grumman'),
 'Main location',
 'Planet associated with the War of Assassins.'),

(3,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'Main battlefield',
 'Planet associated with the Battle of Arrakeen.'),

(4,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'Main location',
 'Planet associated with the Fremen Revolt.'),

(5,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'Main battlefield',
 'Planet associated with Paul Atreides uprising.'),

(6,
 (SELECT planet_id FROM Planets WHERE name = 'Arrakis'),
 'Origin or central planet',
 'Arrakis is recorded as the origin or central planet, not as the only planet involved in the Jihad.');

/*  7. CONFLICT_FACTIONS */

INSERT INTO Conflict_Factions     /* This table links the conflicts to the participating factions and organizations */ 
(conflict_id, fao_id, side, role)
VALUES

-- Battle of Corrin
(1, (SELECT fao_id FROM FaO WHERE name = 'League of Nobles'),
 'Humanity', 'Human alliance'),

(1, (SELECT fao_id FROM FaO WHERE name = 'Thinking Machines'),
 'Opposing side', 'Machine forces'),

-- War of Assassins
(2, (SELECT fao_id FROM FaO WHERE name = 'House Atreides'),
 'Defending side', 'Great House'),

(2, (SELECT fao_id FROM FaO WHERE name = 'House Moritani'),
 'Attacking side', 'Great House'),

-- Battle of Arrakeen
(3, (SELECT fao_id FROM FaO WHERE name = 'House Atreides'),
 'Defending side', 'Defending forces'),

(3, (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen'),
 'Attacking side', 'Military forces'),

(3, (SELECT fao_id FROM FaO WHERE name = 'House Corrino'),
 'Attacking side', 'Imperial forces'),

-- Fremen Revolt
(4, (SELECT fao_id FROM FaO WHERE name = 'Fremen'),
 'Rebelling side', 'Resistance forces'),

(4, (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen'),
 'Opposing side', 'Occupying forces'),

-- Battle of Arrakeen (Paul's Uprising)
(5, (SELECT fao_id FROM FaO WHERE name = 'Fremen'),
 'Atreides', 'Military forces'),

(5, (SELECT fao_id FROM FaO WHERE name = 'House Harkonnen'),
 'Opposing side', 'Military forces'),

(5, (SELECT fao_id FROM FaO WHERE name = 'House Corrino'),
 'Opposing side', 'Imperial forces'),

-- Fremen Jihad
(6, (SELECT fao_id FROM FaO WHERE name = 'Fremen'),
 'Fremen alliance', 'Military forces');


/* 8. CONFLICT_CHARACTERS */

INSERT INTO Conflict_Characters /* Its operation is very similar to that of Conflict_Factions, but here we link conflicts to individual characters */
(conflict_id, character_id, side, role)
VALUES
(5,
 (SELECT character_id FROM Characters WHERE name = 'Paul Atreides'), /* The subquery searches for Paul Atreides's identifier */
 'Atreides', 'Military leader'),

(6,
 (SELECT character_id FROM Characters WHERE name = 'Paul Atreides'),
 'Fremen alliance', 'Religious and political leader');


/*  9. CONFLICT_RESOURCES
All quantities and costs are simulated.
unit_cost is copied from the estimated resource price. */ 

INSERT INTO Conflict_Resources
(conflict_id, resource_id, quantity_used, unit_cost, purpose)
VALUES

-- Battle of Corrin
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Corrin'), /* Search the identifier for the conflict "Battle of Corrin" */
 (SELECT resource_id FROM Resources WHERE name = 'Advanced Machinery'),
 5000, 18000.00,   /* 5,000 represents the number of units used; 18,000.00 represents the cost of each unit */
 'Military equipment and technological infrastructure' /* Describe what the resource was used for */
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Corrin'),
 (SELECT resource_id FROM Resources WHERE name = 'Industrial Minerals'),
 12000, 4000.00,
 'Production of military equipment'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Corrin'),
 (SELECT resource_id FROM Resources WHERE name = 'Military Training'),
 80000, 500.00,
 'Preparation of military forces'
),

-- War of Assassins
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'War of Assassins'),
 (SELECT resource_id FROM Resources WHERE name = 'Advanced Machinery'),
 500, 18000.00,
 'Production and maintenance of weapons'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'War of Assassins'),
 (SELECT resource_id FROM Resources WHERE name = 'Military Training'),
 15000, 500.00,
 'Training of specialized combat forces'
),

-- Battle of Arrakeen
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen'),
 (SELECT resource_id FROM Resources WHERE name = 'Spice Melange'),
 2000, 25000.00,
 'Economic control and strategic resource extraction'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen'),
 (SELECT resource_id FROM Resources WHERE name = 'Military Training'),
 30000, 500.00,
 'Preparation of military forces'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen'),
 (SELECT resource_id FROM Resources WHERE name = 'Advanced Machinery'),
 1200, 18000.00,
 'Military equipment and transport'
),

-- Fremen Revolt
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Revolt'),
 (SELECT resource_id FROM Resources WHERE name = 'Spice Melange'),
 500, 25000.00,
 'Strategic resource control'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Revolt'),
 (SELECT resource_id FROM Resources WHERE name = 'Sandworms'),
 20, 150000.00,
 'Transportation and military mobility'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Revolt'),
 (SELECT resource_id FROM Resources WHERE name = 'Agricultural Products'),
 800, 1200.00,
 'Food supply for combatants'
),

-- Battle of Arrakeen (Paul's Uprising)
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen (Paul''s Uprising)'),
 (SELECT resource_id FROM Resources WHERE name = 'Spice Melange'),
 3000, 25000.00,
 'Strategic and economic resource control'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen (Paul''s Uprising)'),
 (SELECT resource_id FROM Resources WHERE name = 'Sandworms'),
 50, 150000.00,
 'Transportation and military mobility'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen (Paul''s Uprising)'),
 (SELECT resource_id FROM Resources WHERE name = 'Military Training'),
 40000, 500.00,
 'Preparation of military forces'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Battle of Arrakeen (Paul''s Uprising)'),
 (SELECT resource_id FROM Resources WHERE name = 'Advanced Machinery'),
 2000, 18000.00,
 'Military equipment and infrastructure'
),

-- Fremen Jihad
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Jihad'),
 (SELECT resource_id FROM Resources WHERE name = 'Spice Melange'),
 8000, 25000.00,
 'Strategic and economic resource control'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Jihad'),
 (SELECT resource_id FROM Resources WHERE name = 'Sandworms'),
 100, 150000.00,
 'Transportation and military mobility'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Jihad'),
 (SELECT resource_id FROM Resources WHERE name = 'Military Training'),
 120000, 500.00,
 'Training and preparation of military forces'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Jihad'),
 (SELECT resource_id FROM Resources WHERE name = 'Industrial Minerals'),
 15000, 4000.00,
 'Production of military equipment'
),
(
 (SELECT conflict_id FROM Conflicts WHERE name = 'Fremen Jihad'),
 (SELECT resource_id FROM Resources WHERE name = 'Agricultural Products'),
 5000, 1200.00,
 'Food supply and logistical support'
);

/* 10. VERIFY DATA */

SELECT * FROM Planets; /* SELECT retrieve information, * all the columns, FROM: indicates where get the information from Planets: this is the table to query*/
SELECT * FROM FaO;
SELECT * FROM Characters;
SELECT * FROM Resources;
SELECT * FROM Conflicts;
SELECT * FROM Conflict_Characters;
SELECT * FROM Conflict_Factions;
SELECT * FROM Conflict_Planets;
SELECT * FROM Conflict_Resources;

/* 11. VERIFY RECORD COUNTS */  
 /* Verify that the insertion was performed correctly */

SELECT 'Planets' AS table_name, COUNT(*) AS total FROM Planets /* AS allows you to assign an alias that is, a temporary name to a column in the result*/
UNION ALL /* UNION ALL combines the results of several SELECT queries and presents them in a single table */ 
SELECT 'FaO', COUNT(*) FROM FaO /* COUNT(*) counts how many rows exist in a table */ 
UNION ALL
SELECT 'Characters', COUNT(*) FROM Characters
UNION ALL
SELECT 'Resources', COUNT(*) FROM Resources
UNION ALL
SELECT 'Conflicts', COUNT(*) FROM Conflicts
UNION ALL
SELECT 'Conflict_Characters', COUNT(*) FROM Conflict_Characters
UNION ALL
SELECT 'Conflict_Factions', COUNT(*) FROM Conflict_Factions
UNION ALL
SELECT 'Conflict_Planets', COUNT(*) FROM Conflict_Planets
UNION ALL
SELECT 'Conflict_Resources', COUNT(*) FROM Conflict_Resources;


/* Counting the records inserted using subqueries */

SELECT
    (SELECT COUNT(*) FROM Planets) AS planets, /* Count the records in the Planets table and present the result in a column named planets, The same applies to the other tables */
    (SELECT COUNT(*) FROM FaO) AS factions,
    (SELECT COUNT(*) FROM Characters) AS characters,
    (SELECT COUNT(*) FROM Resources) AS resources,
    (SELECT COUNT(*) FROM Conflicts) AS conflicts,
    (SELECT COUNT(*) FROM Conflict_Characters) AS conflict_characters,
    (SELECT COUNT(*) FROM Conflict_Factions) AS conflict_factions,
    (SELECT COUNT(*) FROM Conflict_Planets) AS conflict_planets,
    (SELECT COUNT(*) FROM Conflict_Resources) AS conflict_resources;
