#!/bin/sh

# Retry parameters
max_retries=5
retry_delay=5

# Wait for database loop
for i in $(seq 1 $max_retries); do
  # nc (netcat) checks if 'db' is listening on port 5432
  if nc -z db 5432; then
    echo "Database is ready!"
    # 'exec "$@"' runs whatever command comes next (the CMD in Dockerfile)
    exec "$@"
    break
  else
    echo "Waiting for database... Attempt $i/$max_retries"
    sleep $retry_delay
  fi
done

echo "Failed to connect to database after $max_retries attempts"
exit 1
