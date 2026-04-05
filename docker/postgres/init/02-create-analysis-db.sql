-- Second database in the same cluster (runs once on first init via docker-entrypoint-initdb.d).
-- Primary DB is created from POSTGRES_DB in docker/env/postgres.env (ticket_system).
CREATE DATABASE ticket_analysis_system;
