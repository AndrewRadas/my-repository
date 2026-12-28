FROM postgres:16-alpine

ENV POSTGRES_DB=app_pg \
    POSTGRES_USER=app_user \
    POSTGRES_PASSWORD=app_password

COPY init.sql /docker-entrypoint-initdb.d/
