FROM php:7.4-apache

# Instalasi ekstensi yang dibutuhkan CI3
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd mysqli pdo pdo_mysql

# Aktifkan mod_rewrite untuk menghilangkan index.php di URL
RUN a2enmod rewrite

# Salin source code ke dalam container
COPY src/ /var/www/html/

# Atur izin akses agar Apache bisa membaca file
RUN chown -R www-data:www-data /var/www/html