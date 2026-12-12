/*
=============================================================
Create Database (PostgreSQL - Part 1)
=============================================================
Script Purpose:
    Drops the 'DataWarehouseAnalytics' database if it exists (terminating
    other active connections) and recreates it.

WARNING:
    Running this script will drop the entire 'DataWarehouseAnalytics' database
    if it exists. All data in the database will be permanently deleted.

Usage:
    Execute this script while connected to the 'postgres' database.
    Then switch your connection/session to 'DataWarehouseAnalytics' and
    run Part 2.
=============================================================
*/

-- Terminate active connections so DROP DATABASE does not fail
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = 'DataWarehouseAnalytics'
  AND pid <> pg_backend_pid();

DROP DATABASE IF EXISTS "DataWarehouseAnalytics";

CREATE DATABASE "DataWarehouseAnalytics";