# Dune-Database-SQL
This project is a SQL database based on the Dune books written by Frank Herbert. The database stores relevant information on these points, in addition to including the resources and conflicts that unfold

Dune Database is a relational database project developed using MySQL to organize and analyze information from Frank Herbert's Dune universe.

The project focuses on four main analytical dimensions:

Political Analysis: Factions, organizations, and their participation in conflicts.

Military Analysis: Conflicts, participants, and conflict classifications.

Territorial Analysis: Planets, geographical relationships, and available resources.

Economic Analysis: Resource consumption and estimated conflict costs. 

Instructions for installation and execution Requirements:
Installation:

1.- MySQL Server 8.0 or later.

2.- DBeaver Community or another compatible SQL client

3.- Verify that all four SQL files are located in the same directory 

- the file dune-structure-two is designated to create the structure of the database
- the file dune-data-two is designated to insert the data of the tables
- the files demonstration and dune-queries are designated to perform the four analyses and to demonstrate the use of the database.

Execution 

1.- Open SQL 

2.- Navigate to the project directory if it is necessary

3.- Execute the file dune-structure-two only once 

4.- Execute the file dune-data-two only once

5.- Execute the queries of your preference from the files demonstration and dune-queries

Important: Execute the database creation and data insertion scripts in the correct order. The insertion script is intended to be executed once on a newly created database.

Database Structure

The database consists of nine relational tables:

- Planets: Stores planetary information.
- FaO: Stores factions and organizations.
- Characters: Stores character information.
- Resources: Stores resources and their estimated prices.
- Conflicts: Stores conflict information and classifications.
- Conflict_Characters: Connects characters with conflicts.
- Conflict_Factions: Connects factions and organizations with conflicts.
- Conflict_Planets: Connects planets with conflicts.
- Conflict_Resources: Records resources used in conflicts and their estimated costs.

Analytical Queries

The project includes 12 analytical queries organized into four categories. These queries are in the file dune-queries.

Political Analysis:

- Queries from 1-3, Factions and conflict participation.

Military Analysis:

- Queries from 4-6, Conflict types and participants.

Territorial Analysis:

- Queries from 7-9, Planets, resources, and conflicts.

Economic Analysis: 

- Queries from 10-12, Resource consumption and conflict costs.

Entity Relationship Diagram

The following diagram illustrates the database structure and the relationships between its entities.

These relationships define how the nine tables are connected and establish referential integrity between the entities. Most relationships follow a one-to-many 1:N cardinality, allowing one record in a parent table to be associated with multiple records in a related table.

<img width="790" height="712" alt="imagen" src="https://github.com/user-attachments/assets/ab78c6bb-df48-41ca-9006-202d2cb49d5c" />
