@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Сборка и запуск трёх сервисов: app, prometheus, grafana
docker compose up -d --build
echo.
docker compose ps
echo.
echo Метрики:    http://localhost:8000/metrics
echo Prometheus: http://localhost:9090
echo Grafana:    http://localhost:3000   логин admin / пароль admin
echo Дашборд:    Monitoring Lab
pause
