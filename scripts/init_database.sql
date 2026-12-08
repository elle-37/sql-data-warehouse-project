/*
===========================================================================
Create Database and Schemas
===========================================================================
Script Purpose:
  This script creates a new database named 'DataWarehouse' after checking if it already exists.
  If the database already exists, it is dropped and recreated. Additionally, the script sets up
  three schemas withinthe database: 'bronze', 'silver' and, 'gold'.

WARNING:
  Runnning this script will drop the entire 'DataWarehouse' database if it exists.
  ALL DATA in the database will be deleted permenantly. Proceed with caution and
  ensure you have proper backups before running this script.
*/

USE master;
GO

--Drop if it exists and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
  BEGIN
      ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEADIATE;
      DROP DATABASE DataWarehouse;
END;
GO

--Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

--Use the 'DataWarehouse' database
USE DataWarehouse;
GO

--Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
