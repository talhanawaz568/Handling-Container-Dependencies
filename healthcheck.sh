#!/bin/sh

# Check if database is reachable on the network port
# We use curl to see if the port 5432 is open and responding
if curl -s http://db:5432 | grep -q 'PostgreSQL'; then
  exit 0  # Success! The container is healthy
else
  exit 1  # Failure! The container is unhealthy
fi
