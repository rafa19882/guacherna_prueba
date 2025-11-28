# ============================================
# IMPRESOR AUTOMATICO DE COMANDAS - GUACHERNA BURGERS
# Ejecutar: powershell -ExecutionPolicy Bypass -File "C:\xampp\htdocs\guacherna2\impresor.ps1"
# ============================================

$checkInterval = 2
$carpetaComandas = "C:\fast_comandas\"
$puertoImpresora = "USB001"

# Crear carpeta si no existe
if (-not (Test-Path $carpetaComandas)) {
    New-Item -ItemType Directory -Path $carpetaComandas -Force | Out-Null
    Write-Host "Carpeta creada: $carpetaComandas" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  IMPRESOR AUTOMATICO - GUACHERNA" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Monitoreando: $carpetaComandas" -ForegroundColor Yellow
Write-Host "Puerto: $puertoImpresora" -ForegroundColor Yellow
Write-Host "Intervalo: $checkInterval segundos" -ForegroundColor Yellow
Write-Host ""
Write-Host "Presiona Ctrl+C para detener" -ForegroundColor Red
Write-Host ""

while ($true) {
    $comandas = Get-ChildItem -Path "$carpetaComandas\comanda_*.txt" -ErrorAction SilentlyContinue

    foreach ($comanda in $comandas) {
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Imprimiendo: $($comanda.Name)" -ForegroundColor Green

        try {
            # Metodo directo: copy al puerto de impresora
            cmd /c "copy /b `"$($comanda.FullName)`" `"\\.\$puertoImpresora`"" 2>$null
            
            Start-Sleep -Milliseconds 500

            # Eliminar archivo despues de imprimir
            Remove-Item -Path $comanda.FullName -Force
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] OK - Comanda impresa y eliminada" -ForegroundColor Green
        }
        catch {
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        }
    }

    Start-Sleep -Seconds $checkInterval
}