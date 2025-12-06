@echo off
SETLOCAL

::
:: Laravel Docker Setup Script (Windows)
::

echo.
echo
echo  Starting Laravel Docker Setup
echo 
echo.

:: Step 1: Build and start Docker containers
echo [1/4] Building Docker containers...
docker-compose up -d --build

IF %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to build Docker containers.
    exit /b 1
)
echo Docker containers are up.

:: Step 2: Wait for MySQL to be ready
echo [2/4] Waiting for MySQL to initialize...
timeout /t 10 >nul

:: Step 3: Run migrations
echo [3/4] Running Laravel migrations...
docker exec -i laravel_app php artisan migrate:fresh --force

IF %ERRORLEVEL% NEQ 0 (
    echo ERROR: Migrations failed.
    exit /b 1
)
echo Migrations completed.

:: Step 4: Clear and cache config
echo [4/4] Clearing and caching Laravel config...
docker exec -i laravel_app php artisan config:cache
docker exec -i laravel_app php artisan route:cache
docker exec -i laravel_app php artisan view:cache

echo.
echo
echo  Laravel Docker Setup Complete!
echo 
echo You can now access your app at http://localhost:8000
echo.

ENDLOCAL
pause
