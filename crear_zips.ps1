# Script simplificado para crear ZIPs del portafolio

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  CREADOR DE ZIPs PARA PORTAFOLIO ML" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Crear carpeta de salida
$carpetaZips = "Portafolio_ZIPs"
if (-not (Test-Path $carpetaZips)) {
    New-Item -ItemType Directory -Path $carpetaZips | Out-Null
    Write-Host "Carpeta creada: $carpetaZips" -ForegroundColor Green
}

Write-Host ""
Write-Host "Creando archivos ZIP..." -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Gray
Write-Host ""

$exitosos = 0
$errores = 0

# Desafío 3
Write-Host "[1/5] Procesando: Desafio 3 - Analisis de Churn" -ForegroundColor Cyan
if (Test-Path "Desafio 3") {
    $destino = Join-Path $carpetaZips "Desafio_3_Analisis_Churn.zip"
    if (Test-Path $destino) { Remove-Item $destino -Force }
    
    try {
        Compress-Archive -Path "Desafio 3" -DestinationPath $destino -CompressionLevel Optimal
        $tamano = [math]::Round((Get-Item $destino).Length / 1MB, 2)
        Write-Host "      Creado: Desafio_3_Analisis_Churn.zip ($tamano MB)" -ForegroundColor Green
        $exitosos++
    } catch {
        Write-Host "      Error al crear ZIP" -ForegroundColor Red
        $errores++
    }
} else {
    Write-Host "      Carpeta no encontrada" -ForegroundColor Red
    $errores++
}
Write-Host ""

# Desafío 4
Write-Host "[2/5] Procesando: Desafio 4 - Clasificacion de Ramen" -ForegroundColor Cyan
if (Test-Path "Desafio 4") {
    $destino = Join-Path $carpetaZips "Desafio_4_Clasificacion_Ramen.zip"
    if (Test-Path $destino) { Remove-Item $destino -Force }
    
    try {
        Compress-Archive -Path "Desafio 4" -DestinationPath $destino -CompressionLevel Optimal
        $tamano = [math]::Round((Get-Item $destino).Length / 1MB, 2)
        Write-Host "      Creado: Desafio_4_Clasificacion_Ramen.zip ($tamano MB)" -ForegroundColor Green
        $exitosos++
    } catch {
        Write-Host "      Error al crear ZIP" -ForegroundColor Red
        $errores++
    }
} else {
    Write-Host "      Carpeta no encontrada" -ForegroundColor Red
    $errores++
}
Write-Host ""

# Desafío 6
Write-Host "[3/5] Procesando: Desafio 6 - Prediccion de Ventas ARIMA" -ForegroundColor Cyan
if (Test-Path "Desafio 6") {
    $destino = Join-Path $carpetaZips "Desafio_6_Prediccion_Ventas_ARIMA.zip"
    if (Test-Path $destino) { Remove-Item $destino -Force }
    
    try {
        Compress-Archive -Path "Desafio 6" -DestinationPath $destino -CompressionLevel Optimal
        $tamano = [math]::Round((Get-Item $destino).Length / 1MB, 2)
        Write-Host "      Creado: Desafio_6_Prediccion_Ventas_ARIMA.zip ($tamano MB)" -ForegroundColor Green
        $exitosos++
    } catch {
        Write-Host "      Error al crear ZIP" -ForegroundColor Red
        $errores++
    }
} else {
    Write-Host "      Carpeta no encontrada" -ForegroundColor Red
    $errores++
}
Write-Host ""

# Desafío 7
Write-Host "[4/5] Procesando: Desafio 7 - Preprocesamiento de Datos" -ForegroundColor Cyan
if (Test-Path "Desafio 7") {
    $destino = Join-Path $carpetaZips "Desafio_7_Preprocesamiento_Datos.zip"
    if (Test-Path $destino) { Remove-Item $destino -Force }
    
    try {
        Compress-Archive -Path "Desafio 7" -DestinationPath $destino -CompressionLevel Optimal
        $tamano = [math]::Round((Get-Item $destino).Length / 1MB, 2)
        Write-Host "      Creado: Desafio_7_Preprocesamiento_Datos.zip ($tamano MB)" -ForegroundColor Green
        $exitosos++
    } catch {
        Write-Host "      Error al crear ZIP" -ForegroundColor Red
        $errores++
    }
} else {
    Write-Host "      Carpeta no encontrada" -ForegroundColor Red
    $errores++
}
Write-Host ""

# Prueba
Write-Host "[5/5] Procesando: Prueba - Prediccion de Precios de Vuelos" -ForegroundColor Cyan
if (Test-Path "Prueba") {
    $destino = Join-Path $carpetaZips "Prueba_Prediccion_Precios_Vuelos.zip"
    if (Test-Path $destino) { Remove-Item $destino -Force }
    
    try {
        Compress-Archive -Path "Prueba" -DestinationPath $destino -CompressionLevel Optimal
        $tamano = [math]::Round((Get-Item $destino).Length / 1MB, 2)
        Write-Host "      Creado: Prueba_Prediccion_Precios_Vuelos.zip ($tamano MB)" -ForegroundColor Green
        $exitosos++
    } catch {
        Write-Host "      Error al crear ZIP" -ForegroundColor Red
        $errores++
    }
} else {
    Write-Host "      Carpeta no encontrada" -ForegroundColor Red
    $errores++
}
Write-Host ""

# Resumen
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Gray
Write-Host ""
Write-Host "RESUMEN:" -ForegroundColor Cyan
Write-Host "  ZIPs creados exitosamente: $exitosos" -ForegroundColor Green
if ($errores -gt 0) {
    Write-Host "  Errores: $errores" -ForegroundColor Red
}

if ($exitosos -gt 0) {
    Write-Host ""
    Write-Host "Los archivos ZIP estan en: $carpetaZips\" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Archivos creados:" -ForegroundColor Cyan
    Get-ChildItem $carpetaZips -Filter "*.zip" | ForEach-Object {
        $tamano = "{0:N2} MB" -f ($_.Length / 1MB)
        Write-Host "  - $($_.Name) - $tamano" -ForegroundColor Gray
    }
    Write-Host ""
    Write-Host "Listo para subir a tu portafolio de Notion!" -ForegroundColor Green
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
