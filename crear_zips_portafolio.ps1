# Script para crear ZIPs del portafolio
# Ejecutar: .\crear_zips_portafolio.ps1

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  CREADOR DE ZIPs PARA PORTAFOLIO" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Crear carpeta de salida para los ZIPs
$carpetaZips = "Portafolio_ZIPs"
if (-not (Test-Path $carpetaZips)) {
    New-Item -ItemType Directory -Path $carpetaZips | Out-Null
    Write-Host "📁 Carpeta creada: $carpetaZips" -ForegroundColor Green
}

Write-Host "`n📦 Creando archivos ZIP..." -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Gray
Write-Host ""

$exitosos = 0
$fallidos = 0

foreach ($proyecto in $proyectos) {
    $carpetaOrigen = $proyecto.Carpeta
    $nombreZip = $proyecto.NombreZip
    $titulo = $proyecto.Titulo
    $rutaDestino = Join-Path $carpetaZips $nombreZip
    
    Write-Host "🔄 Procesando: $titulo" -ForegroundColor Cyan
    
    # Verificar que la carpeta existe
    if (-not (Test-Path $carpetaOrigen)) {
        Write-Host "   ❌ No se encontró la carpeta: $carpetaOrigen" -ForegroundColor Red
        $fallidos++
        continue
    }
    
    # Verificar que exista el README
    $readmePath = Join-Path $carpetaOrigen "README.md"
    if (-not (Test-Path $readmePath)) {
        Write-Host "   ⚠️  ADVERTENCIA: No se encontró README.md" -ForegroundColor Yellow
    }
    
    # Verificar que existan screenshots
    $screenshotsPath = Join-Path $carpetaOrigen "screenshots"
    if (Test-Path $screenshotsPath) {
        $numScreenshots = (Get-ChildItem $screenshotsPath -File).Count
        Write-Host "   📸 Screenshots encontradas: $numScreenshots" -ForegroundColor Gray
        
        if ($numScreenshots -eq 0) {
            Write-Host "   ⚠️  La carpeta screenshots está vacía" -ForegroundColor Yellow
        }
    } else {
        Write-Host "   ⚠️  No hay carpeta de screenshots" -ForegroundColor Yellow
    }
    
    # Eliminar ZIP existente si existe
    if (Test-Path $rutaDestino) {
        Remove-Item $rutaDestino -Force
    }
    
    try {
        # Crear el ZIP
        Compress-Archive -Path $carpetaOrigen -DestinationPath $rutaDestino -CompressionLevel Optimal
        
        # Obtener tamaño del archivo
        $tamano = (Get-Item $rutaDestino).Length / 1MB
        $tamanoFormateado = "{0:N2} MB" -f $tamano
        
        Write-Host "   ✅ ZIP creado: $nombreZip ($tamanoFormateado)" -ForegroundColor Green
        $exitosos++
    }
    catch {
        Write-Host "   ❌ Error al crear ZIP: $($_.Exception.Message)" -ForegroundColor Red
        $fallidos++
    }
    
    Write-Host ""
}

# Resumen final
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Gray
Write-Host "`n📊 RESUMEN:" -ForegroundColor Cyan
Write-Host "   ✅ ZIPs creados exitosamente: $exitosos" -ForegroundColor Green
if ($fallidos -gt 0) {
    Write-Host "   ❌ Fallidos: $fallidos" -ForegroundColor Red
}

if ($exitosos -gt 0) {
    Write-Host "`n📂 Los archivos ZIP están en: $carpetaZips" -ForegroundColor Yellow
    Write-Host "`n🎉 ¡Listo para subir a tu portafolio de Notion!" -ForegroundColor Green
    
    # Mostrar lista de archivos creados
    Write-Host "`n📦 Archivos creados:" -ForegroundColor Cyan
    Get-ChildItem $carpetaZips -Filter "*.zip" | ForEach-Object {
        $tamano = "{0:N2} MB" -f ($_.Length / 1MB)
        Write-Host "   • $($_.Name) - $tamano" -ForegroundColor Gray
    }
}

Write-Host "`n╔═══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  CHECKLIST ANTES DE SUBIR:                           ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host "  [ ] Todos los notebooks ejecutados completamente" -ForegroundColor White
Write-Host "  [ ] READMEs revisados y completos" -ForegroundColor White
Write-Host "  [ ] Capturas de pantalla tomadas (3-6 por proyecto)" -ForegroundColor White
Write-Host "  [ ] Datos incluidos en cada carpeta" -ForegroundColor White
Write-Host "  [ ] ZIPs probados (extraer y verificar)" -ForegroundColor White
Write-Host ""
