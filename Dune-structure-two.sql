
/*
 Dune project 
 DUNE DATABASE PROJECT
 This is the script #1 designated to create 
the structure of the database

This database stores information about:
- Planets
- Houses and factions
- Characters
- Resources
- Conflicts
*/

/* Command lines were commented out as necessary; 
 * those that are identical were not commented out,
 * in order to avoid redundancy */

CREATE SCHEMA IF NOT EXISTS dune_database_final; 

USE dune_database_final;


/* 1. PLANETS */

CREATE TABLE IF NOT EXISTS Planets (
    planet_id INT AUTO_INCREMENT PRIMARY KEY,/* Define the PK, can't repeat, can't be NULL*/
    name VARCHAR(100) NOT NULL UNIQUE,/*NOT NULL because this fields needs a value*/
    climate VARCHAR(100),
    main_resource VARCHAR(150), /*VARCHAR is for information in text (lenght of text)*/
    industrial_level VARCHAR(30)
);

/* 2. FaO: FACTIONS AND ORGANIZATIONS */ /* A group of people united by common ideas, interests, or
 *  stances within a larger organization, party, movement, or collective.*/ 

CREATE TABLE IF NOT EXISTS FaO (
    fao_id INT AUTO_INCREMENT PRIMARY KEY, 
    name VARCHAR(100) NOT NULL UNIQUE, /*UNIQUE prevents the repetition in two records*/ 
    home_planet_id INT,
    motto VARCHAR(255),
    type VARCHAR(50),

    CONSTRAINT fk_fao_planet /* CONSTRINT is to control the information to keep or add to the table*/
        FOREIGN KEY (home_planet_id) /*FK conects with other table*/
        REFERENCES Planets(planet_id)/*make a reference to "destination"*/
        ON UPDATE CASCADE /* Ensures to update automatically the data if it changes */ 
        ON DELETE RESTRICT /* Indicate we can´t delete a data if there's a tables using it as a reference */  
);

/* 3. CHARACTERS */ 

CREATE TABLE IF NOT EXISTS Characters (
    character_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    birth_year INT NULL,
    home_planet_id INT,
    fao_id INT NOT NULL,

    CONSTRAINT fk_character_planet /*This constraint conects characters with planets */ 
        FOREIGN KEY (home_planet_id)
        REFERENCES Planets(planet_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_character_fao /*This constraint conects characters with FaO */ 
        FOREIGN KEY (fao_id)
        REFERENCES FaO(fao_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

/* 4. RESOURCES */

CREATE TABLE IF NOT EXISTS Resources (
    resource_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT, /* TEXT is use to store more text than VARCHAR and it doesn´t need a limit*/
    planet_id INT,
    unit VARCHAR(50),
    estimated_unit_price DECIMAL(12,2) NULL,/* (12,2) the 12 is the number of digits this value can have, 2 is the numbers of decimal digits*/ 
    currency VARCHAR(20) DEFAULT 'Solari', /* DEFAULT if we don´t specify the value the DB give it automatically */ 
    price_status VARCHAR(30) DEFAULT 'NOT_ESTIMATED', /*If we don´t specify a price the default gives NOT ESTIMATED */ 

    CONSTRAINT fk_resource_planet /* Conects Resources with planets*/ 
        FOREIGN KEY (planet_id)
        REFERENCES Planets(planet_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_planet_resource
        UNIQUE (planet_id, name),/*Creates a composite constrain, means the combination of those columns can´t repeat */ 

    CONSTRAINT chk_resource_price /*CHECK. Verify that the data meets a condition before allowing its insertion or update. */
        CHECK ( 
            estimated_unit_price IS NULL /* the price must be true in one of this conditions */ 
            OR estimated_unit_price >= 0
        )
);

/* 5. CONFLICTS */ 

CREATE TABLE IF NOT EXISTS Conflicts (
    conflict_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_year INT,
    end_year INT,
    conflict_type VARCHAR(100),
    objective TEXT,
    cause TEXT,
    outcome TEXT,
    consequences TEXT,
    description TEXT,

    CONSTRAINT chk_conflict_years /* This constraint have the objective to validate the consistency of the dates */ 
        CHECK (
            end_year IS NULL
            OR start_year IS NULL
            OR end_year >= start_year
        )
);

/* 6. CONFLICT_CHARACTERS */ 

CREATE TABLE IF NOT EXISTS Conflict_Characters (
    conflict_character_id INT AUTO_INCREMENT PRIMARY KEY,
    conflict_id INT NOT NULL,
    character_id INT NOT NULL,
    side VARCHAR(150),
    role VARCHAR(100),

    CONSTRAINT fk_cc_conflict /* Conects the participation with a existing conflict*/
        FOREIGN KEY (conflict_id)
        REFERENCES Conflicts(conflict_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_cc_character /* Conects the paticipation with a existing character*/ 
        FOREIGN KEY (character_id)
        REFERENCES Characters(character_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_conflict_character /*Prevents the same character from being registered twice in the same conflict */ 
        UNIQUE (conflict_id, character_id) /* UNIQUE is to control the combination, not each column individually*/ 


);

/* 7. CONFLICT_FACTIONS */ 

CREATE TABLE IF NOT EXISTS Conflict_Factions (
    conflict_faction_id INT AUTO_INCREMENT PRIMARY KEY,
    conflict_id INT NOT NULL,
    fao_id INT NOT NULL,
    side VARCHAR(150),
    role VARCHAR(100),

    CONSTRAINT fk_cf_conflict /*Conects the participation with a existing conflict */ 
        FOREIGN KEY (conflict_id)
        REFERENCES Conflicts(conflict_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_cf_fao /*Conects the participation with a existing Faction/organization */
        FOREIGN KEY (fao_id)
        REFERENCES FaO(fao_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_conflict_faction /* Prevent the same organization from registering twice for the same conflict.*/ 
        UNIQUE (conflict_id, fao_id)
);

/* 8. CONFLICT_PLANETS */ 

CREATE TABLE IF NOT EXISTS Conflict_Planets (
    conflict_planet_id INT AUTO_INCREMENT PRIMARY KEY,
    conflict_id INT NOT NULL,
    planet_id INT NOT NULL,
    location_role VARCHAR(100),
    notes TEXT,

    CONSTRAINT fk_cp_conflict /* Verify that the conflict exists*/ 
        FOREIGN KEY (conflict_id)
        REFERENCES Conflicts(conflict_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_cp_planet /* Verify that the planet exists*/ 
        FOREIGN KEY (planet_id)
        REFERENCES Planets(planet_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_conflict_planet /*Avoid registering the same planet twice within the same conflict */ 
        UNIQUE (conflict_id, planet_id)
);

/* 9. CONFLICT_RESOURCES */ 

CREATE TABLE IF NOT EXISTS Conflict_Resources (
    conflict_resource_id INT AUTO_INCREMENT PRIMARY KEY,
    conflict_id INT NOT NULL,
    resource_id INT NOT NULL,
    quantity_used DECIMAL(14,2) NOT NULL,
    unit_cost DECIMAL(14,2),
    purpose VARCHAR(150),

    CONSTRAINT fk_cr_conflict /*Connect the economic record to an existing conflict  */ 
        FOREIGN KEY (conflict_id)
        REFERENCES Conflicts(conflict_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_cr_resource /*Connect the financial record to an existing resource */ 
        FOREIGN KEY (resource_id)
        REFERENCES Resources(resource_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_conflict_resource /*Prevent the same resource from appearing twice for the same conflict */
        UNIQUE (conflict_id, resource_id),

    CONSTRAINT chk_quantity_used /*Verify that the quantity used is greater than zero */ 
        CHECK (quantity_used > 0),

    CONSTRAINT chk_unit_cost /* Ensure that the unit cost: Is NULL, if it is not available. If Is greater than or equal to zero, if it exists.
Negative costs are not permitted.*/ 
        CHECK (unit_cost IS NULL OR unit_cost >= 0)
);

/* 10. VERIFY TABLES */ 

SHOW TABLES;

DESCRIBE characters; /* Displays the table structure.*/ 
DESCRIBE fao; 
DESCRIBE planets; 
DESCRIBE resources;
DESCRIBE conflicts; 
DESCRIBE conflict_characters; 
DESCRIBE conflict_factions; 
DESCRIBE conflict_planets; 
DESCRIBE conflict_resources; 




