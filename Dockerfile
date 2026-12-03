# Imagen para publicar la demo (por ejemplo en Render): PHP 8 + Apache + SQLite.
FROM php:8.3-apache

RUN apt-get update \
 && apt-get install -y --no-install-recommends sqlite3 \
 && rm -rf /var/lib/apt/lists/*

COPY . /var/www/html/

# Base de datos de demostración: se crea al construir la imagen con los datos de ejemplo
# y vuelve a su estado inicial cada vez que el servicio se reinicia.
RUN mkdir -p /var/www/data \
 && sqlite3 /var/www/data/hotel.sqlite < /var/www/html/db/hotel.sqlite.sql \
 && chown -R www-data:www-data /var/www/data \
 && rm -f /var/www/html/Dockerfile /var/www/html/render.yaml

ENV DB_SQLITE=/var/www/data/hotel.sqlite
# Apache pasa la variable a PHP y Render indica el puerto con $PORT
RUN echo 'PassEnv DB_SQLITE' > /etc/apache2/conf-enabled/env.conf \
 && sed -ri 's/Listen 80/Listen ${PORT}/' /etc/apache2/ports.conf \
 && sed -ri 's/<VirtualHost \*:80>/<VirtualHost *:${PORT}>/' /etc/apache2/sites-available/000-default.conf
ENV PORT=10000
EXPOSE 10000
