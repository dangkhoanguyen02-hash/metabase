@echo off
SET IMAGE_NAME=metabase-local
SET PORT=3000

echo [1/2] Dang build Docker image tu source...
:: Them tham so --build-arg de fixed loi "Insufficient input [:version]"
docker build -t %IMAGE_NAME% --build-arg VERSION=v0.0.0-local .

if %ERRORLEVEL% NEQ 0 (
    echo [LOI] Build image khong thanh cong!
    pause
    exit /b %ERRORLEVEL%
)

echo [2/2] Dang khoi chay Metabase tai http://localhost:%PORT%...
docker run --rm ^
    -p %PORT%:3000 ^
    --name metabase_dev ^
    %IMAGE_NAME%

pause
