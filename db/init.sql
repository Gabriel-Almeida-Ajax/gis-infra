-- ==== Roles (idempotentes) ====

-- GeoNetwork
DO
$$
BEGIN
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'gn') THEN
      CREATE ROLE gn LOGIN PASSWORD 'gnpassword';
   ELSE
      ALTER ROLE gn WITH LOGIN PASSWORD 'gnpassword';
   END IF;
END
$$;

-- Keycloak
DO
$$
BEGIN
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'kc') THEN
      CREATE ROLE kc LOGIN PASSWORD 'kcpassword';
   ELSE
      ALTER ROLE kc WITH LOGIN PASSWORD 'kcpassword';
   END IF;
END
$$;

-- extensões úteis no DB principal "gis"
\connect gis
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS postgis_topology;

-- create database keycloak

CREATE DATABASE keycloak
    WITH 
    OWNER = kc
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.utf8'
    LC_CTYPE = 'en_US.utf8'
    TEMPLATE template0
    CONNECTION LIMIT = -1;

    
