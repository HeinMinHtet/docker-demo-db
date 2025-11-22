FROM mysql:8.0

# Default credentials for local testing (override at runtime if needed)
ENV MYSQL_ROOT_PASSWORD=db \
    MYSQL_DATABASE=myflask-app-db \
    MYSQL_USER=appuser \
    MYSQL_PASSWORD=apppass

# Initialize schema (runs automatically on first startup)
COPY initdb.d/ /docker-entrypoint-initdb.d/

EXPOSE 3306

