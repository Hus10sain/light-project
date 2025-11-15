FROM php:8.2-fpm

# تثبيت الأدوات الأساسية
RUN apt-get update && apt-get install -y \
    git \
    curl \
    unzip \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libicu-dev \
    libzip-dev \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    nano

# تثبيت امتدادات PHP المطلوبة
RUN docker-php-ext-install pdo_mysql mbstring zip exif pcntl bcmath gd calendar intl

# تثبيت Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# تعيين مجلد العمل
WORKDIR /var/www/html
