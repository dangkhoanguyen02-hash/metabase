@echo off
SET IMAGE_NAME=metabase-ee-local
SET PORT=3000

echo [1/2] Dang build Docker image cho ban Enterprise...
:: Them tham so --build-arg MB_EDITION=ee de build source Enterprise
docker build -t %IMAGE_NAME% --build-arg MB_EDITION=ee --build-arg VERSION=v0.0.0-local-ee .

if %ERRORLEVEL% NEQ 0 (
    echo [LOI] Build image khong thanh cong!
    pause
    exit /b %ERRORLEVEL%
)

echo [2/2] Dang khoi chay Metabase Enterprise tai http://localhost:%PORT%...
docker run --rm ^
    -p %PORT%:3000 ^
    --name metabase_ee_dev ^
    %IMAGE_NAME%

pause
