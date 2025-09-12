#!/bin/bash

set -e

create_user_and_db() {
  local db=$1
  local user=$2
  local pw=$3

  echo "Creating user '$user' for database '$db'"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" -d postgres -c "
    CREATE ROLE $user WITH LOGIN PASSWORD '$pw';
    ALTER ROLE $user CREATEDB;
    ALTER ROLE $user CREATEROLE;
  "

  echo "Creating database '$db'"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" -d postgres -c "
    CREATE DATABASE $db OWNER $user;
  "

  echo "Setting correct user permissions for '$user' on database '$db'"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" -d postgres -c "
    ALTER SCHEMA public OWNER TO $user;
    GRANT ALL ON SCHEMA public TO $user;

    GRANT CONNECT ON DATABASE $db TO $user;
    GRANT USAGE ON SCHEMA public TO $user;
    GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO $user;
    GRANT USAGE, UPDATE ON ALL SEQUENCES IN SCHEMA public TO $user;
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO $user;
    ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, UPDATE ON SEQUENCES TO $user;
  "
}

create_user_and_db "league_competition_db" "league_competition_user" "league_competition_pw"
create_user_and_db "rating_service_db" "rating_service_user" "rating_service_pw"
create_user_and_db "genesis_connector_service_db" "genesis_connector_service_user" "genesis_connector_service_pw"
