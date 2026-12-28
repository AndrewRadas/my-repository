FROM php:7.0.30-apache

RUN sed -i '/stretch-updates/d; s|http://deb.debian.org/debian|http://archive.debian.org/debian|g; s|http://security.debian.org/debian-security|http://archive.debian.org/debian-security|g' /etc/apt/sources.list \
    && apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends --allow-unauthenticated libpq-dev \
    && docker-php-ext-install mysqli pdo pdo_pgsql \
    && rm -rf /var/lib/apt/lists/*
