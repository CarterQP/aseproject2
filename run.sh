#!/bin/bash

# 
# Laravel Automated Deployment
#

# Exit immediately if a command exits with a non-zero status
set -e

# Define project paths
PROJECT_DIR=$(pwd)
PHP_BIN=$(which php)
COMPOSER_BIN=$(which composer)

echo "Starting Laravel deployment..."
echo "Project directory: $PROJECT_DIR"

# Step 1: Install/update Composer dependencies
echo "Installing Composer dependencies..."
$COMPOSER_BIN install --no-interaction --prefer-dist --optimize-autoloader

# Step 2: Clear and cache configs
echo "Clearing and caching config, routes, and views..."
$PHP_BIN artisan config:clear
$PHP_BIN artisan config:cache
$PHP_BIN artisan route:clear
$PHP_BIN artisan route:cache
$PHP_BIN artisan view:clear
$PHP_BIN artisan view:cache

# Step 3: Run migrations
echo "Running database migrations..."
$PHP_BIN artisan migrate --force

# Step 4: Set correct permissions
echo "Setting permissions for storage and bootstrap/cache..."
chmod -R 775 storage bootstrap/cache

# Step 5: Deployment complete
echo "--------------------------------"
echo "Laravel deployment completed successfully!"
echo "--------------------------------"

# Optional: start Laravel server (if you wanna work on it)
# echo "Starting Laravel server..."
# $PHP_BIN artisan serve --host=127.0.0.1 --port=8000
