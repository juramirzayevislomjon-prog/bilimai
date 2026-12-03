@echo off
rem BILIM AI - one-click start (Windows)
cd /d "%~dp0"

docker info >nul 2>&1
if errorlevel 1 goto nodocker

if not exist .env copy .env.example .env >nul

echo Building and starting containers (first time: 5-15 minutes, needs internet)...
docker compose up -d --build
if errorlevel 1 goto builderror

echo Waiting for the API...
set /a n=0
:wait
curl -fsS http://localhost:8000/api/health/ >nul 2>&1
if not errorlevel 1 goto ready
set /a n+=1
if %n% gtr 90 goto apitimeout
timeout /t 2 /nobreak >nul
goto wait

:ready
rem Data from the repository (data\backup.sql): import once
if not exist data\backup.sql goto done
if exist data\.restored goto done
echo Importing project data (database + files)...
docker compose exec -T db psql -q -v ON_ERROR_STOP=1 -U bilimai bilimai < data\backup.sql >nul
if errorlevel 1 goto importerror
if exist data\media docker compose cp data\media\. api:/app/media >nul
docker compose exec -T -u root api chown -R app:app /app/media
type nul > data\.restored
echo Data imported.

:done
echo.
echo READY:  http://localhost:3000
echo Login:  teacher / student / parent    Password: Demo12345!
start http://localhost:3000
pause
exit /b 0

:nodocker
echo ERROR: Docker is not running. Open Docker Desktop, wait for "Engine running", then run this again.
pause
exit /b 1

:builderror
echo ERROR: build failed. Check the internet connection and run start.bat again.
pause
exit /b 1

:apitimeout
echo ERROR: API did not answer in 3 minutes. Run: docker compose logs api
pause
exit /b 1

:importerror
echo ERROR: data import failed. Run start.bat again, or see README section 0.6.
pause
exit /b 1
