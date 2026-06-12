# main image
FROM php:8.3-fpm

# installing main dependencies
ENV DEBIAN_FRONTEND=noninteractive

# Install PHP and System Dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git \
        ffmpeg \
        libzip-dev \
        unzip \
        libfreetype6-dev \
        libicu-dev \
        libjpeg62-turbo-dev \
        libpng-dev \
        libwebp-dev \
        libxpm-dev \
        zlib1g-dev \
        supervisor \
        cron \
        default-mysql-client \
        nginx && \
    docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp && \
    docker-php-ext-configure intl && \
    docker-php-ext-install -j$(nproc) \
        bcmath \
        calendar \
        exif \
        gd \
        intl \
        mysqli \
        pdo \
        pdo_mysql \
        zip \
        pcntl && \
    pecl install xdebug && \
    docker-php-ext-enable xdebug && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Install Composer
COPY --from=composer:2.7 /usr/bin/composer /usr/local/bin/composer

# installing node js
COPY --from=node:23 /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=node:23 /usr/local/bin/node /usr/local/bin/node
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm

# installing global node dependencies
RUN npm install -g npx
RUN npm install -g laravel-echo-server

# arguments
ARG container_project_path
ARG uid
ARG user

# Set Working Directory
WORKDIR $container_project_path

# Create and Setup Non-Root User
RUN useradd -G www-data,root -u $uid -d /home/$user $user && \
    mkdir -p /home/$user/.composer && \
    chown -R $user:$user /home/$user && \
    chown -R $user:www-data $container_project_path /var/log/supervisor && \
    chmod -R 775 $container_project_path

# Copy Configuration Files
COPY ./.configs/nginx/conf.d/nginx.conf /etc/nginx/nginx.conf
COPY ./.configs/php/xdebug.ini /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

# Switch to Non-Root User
USER $user

# Expose Ports
EXPOSE 9000

# Start Supervisor
CMD ["php-fpm"]