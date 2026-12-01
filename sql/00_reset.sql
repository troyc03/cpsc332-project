-- Run this FIRST when rebuilding the database from scratch.
-- The supplied world-mysql-creation-file.sql drops City and Country one at a time.
-- That fails once the foreign keys exist, so remove the whole database instead.
DROP DATABASE IF EXISTS world;
