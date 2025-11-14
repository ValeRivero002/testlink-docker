# PHP 5.6 + Apache (compatible con TestLink 1.9.0 y extensión mysql)
FROM php:5.6-apache

# Arreglar repos viejos de Debian "stretch" -> usar archive.debian.org
RUN sed -i 's/deb.debian.org\/debian/archive.debian.org\/debian/g' /etc/apt/sources.list \
    && sed -i '/security.debian.org/d' /etc/apt/sources.list \
    && sed -i '/stretch-updates/d' /etc/apt/sources.list

RUN apt-get -o Acquire::Check-Valid-Until=false \
            -o Acquire::AllowInsecureRepositories=true \
            -o Acquire::AllowDowngradeToInsecureRepositories=true \
            update && \
    apt-get install -y --allow-unauthenticated \
      libpng-dev libjpeg-dev libfreetype6-dev libxml2-dev unzip && \
    docker-php-ext-configure gd --with-freetype-dir=/usr/include/ --with-jpeg-dir=/usr/include/ && \
    docker-php-ext-install mysql mysqli gd xml && \
    rm -rf /var/lib/apt/lists/*

# Copiar tu carpeta de TestLink ya extraída
# ⚠️ Cambia "testlink" si tu carpeta se llama distinto (por ejemplo testlink-1.9.0)
COPY testlink /var/www/html/testlink

# Permisos para Apache
RUN chown -R www-data:www-data /var/www/html/testlink

EXPOSE 80
WORKDIR /var/www/html/testlink



