#!/bin/bash

# This deletes all docker containers
docker rm owl-database
docker rm owl-league-competition-service
docker rm owl-rating-service
docker rm owl-competition-ui
docker rm owl-genesis-connector-service

# This deletes all the locally stored data
docker volume rm local-setup_bvdg_owl_postgres_data
