@echo off
REM
REM Laravel Automated Deployment (Windows)
REM

SETLOCAL

REM Define paths (adjust if necessary)
SET PROJECT_DIR=%CD%
SET PHP_BIN=C:\xampp\php\php.exe
SET COMPOSER_BIN=C:\xampp\php\composer.phar

echo Starting Laravel deployment...
echo Project directory: %PROJECT_DIR%

REM Step 1: Install/update Composer dependencies
echo Installing Composer dependencies...
%PHP_BIN% %COMPOSER_BIN% install --no-interaction --prefer-dist --optimize-autoloader

REM Step 2: Clear and cache configs
echo Clearing and caching config, routes, and views...
%PHP_BIN% artisan config:clear
%PHP_BIN% artisan config:cache
%PHP_BIN% artisan route:clear
%PHP_BIN% artisan route:cache
%PHP_BIN% artisan view:clear
%PHP_BIN% artisan view:cache

REM Step 3: Run migrations
echo Running database migrations...
%PHP_BIN% artisan migrate --force

REM Step 4: Set permissions for storage and bootstrap/cache
echo Setting permissions for storage and bootstrap/cache...
REM Windows handles permissions differently; skipping chmod
REM Make sure the user running XAMPP has write access


REM Step 5: Deployment complete
echo 
echo Laravel deployment completed successfully!
echo

REM Optional: Start Laravel server
REM echo Starting Laravel server...
REM %PHP_BIN% artisan serve --host=127.0.0.1 --port=8000

ENDLOCAL
pause
