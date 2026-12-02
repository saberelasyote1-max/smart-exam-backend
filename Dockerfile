FROM php:8.4-cli

# تثبيت الأدوات والامتدادات المطلوبة لـ Laravel وMySQL
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    && docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath gd zip \
    && rm -rf /var/lib/apt/lists/*

# نسخ Composer من الصورة الرسمية
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

# نسخ ملفات Composer أولاً للاستفادة من الكاش
COPY composer.json composer.lock ./

# تثبيت حزم الإنتاج فقط بدون dev وبدون تشغيل scripts أو npm
RUN composer install \
    --no-dev \
    --no-interaction \
    --no-plugins \
    --no-scripts \
    --prefer-dist \
    --optimize-autoloader

# نسخ باقي ملفات المشروع
COPY . .

# التأكد من صلاحيات مجلدات التخزين والكاش
RUN mkdir -p storage/framework/cache storage/framework/sessions storage/framework/views bootstrap/cache \
    && chmod -R 775 storage bootstrap/cache

# تشغيل سيرفر Laravel على المنفذ الذي توفره Railway
CMD ["sh", "-c", "php artisan config:clear && php artisan migrate --force && php artisan serve --host=0.0.0.0 --port=8000"]