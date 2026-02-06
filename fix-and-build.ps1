# Скрипт для установки зависимостей и сборки сайта
Write-Host "=== Установка зависимостей ===" -ForegroundColor Cyan
npm install

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n=== Зависимости установлены! Запускаю билд ===" -ForegroundColor Green
    npm run build
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n=== Билд успешен! Запускаю сайт ===" -ForegroundColor Green
        npm run dev
    } else {
        Write-Host "`n=== Ошибка билда! Смотри ошибки выше ===" -ForegroundColor Red
        Read-Host "Нажми Enter чтобы закрыть"
    }
} else {
    Write-Host "`n=== Ошибка установки зависимостей! ===" -ForegroundColor Red
    Read-Host "Нажми Enter чтобы закрыть"
}
