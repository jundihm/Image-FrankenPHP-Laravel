
FROM dunglas/frankenphp:latest

WORKDIR /app

# Install only commonly required Laravel extensions
RUN install-php-extensions \
    pdo_mysql \
    mbstring \
    bcmath \
    pcntl \
    exif \
    zip \
    opcache

# PHP production configuration
RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"

RUN printf '%s\n' \
    'opcache.enable=1' \
    'opcache.enable_cli=1' \
    'opcache.memory_consumption=128' \
    'opcache.interned_strings_buffer=16' \
    'opcache.max_accelerated_files=20000' \
    'opcache.validate_timestamps=0' \
    'memory_limit=256M' \
    'upload_max_filesize=64M' \
    'post_max_size=64M' \
    'max_execution_time=120' \
    > "$PHP_INI_DIR/conf.d/laravel.ini"

ENV APP_ENV=production
ENV OCTANE_SERVER=frankenphp

EXPOSE 8000

ENTRYPOINT ["php", "artisan", "octane:frankenphp"]
