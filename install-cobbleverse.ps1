# Script para instalar Cobbleverse completo en el servidor
Write-Output "=== Instalando COBBLEVERSE 1.7.2 ==="

# Cargar el índice
$index = Get-Content ".\COBBLEVERSE-1.7.2-extracted\modrinth.index.json" | ConvertFrom-Json
$serverFiles = $index.files | Where-Object { $_.env.server -eq "required" }

Write-Output "Total de archivos a descargar: $($serverFiles.Count)"

# Crear directorios necesarios
if (!(Test-Path ".\data\mods")) { New-Item -ItemType Directory -Path ".\data\mods" -Force | Out-Null }
if (!(Test-Path ".\data\world\datapacks")) { New-Item -ItemType Directory -Path ".\data\world\datapacks" -Force | Out-Null }
if (!(Test-Path ".\data\resourcepacks")) { New-Item -ItemType Directory -Path ".\data\resourcepacks" -Force | Out-Null }

# Contadores
$totalFiles = $serverFiles.Count
$currentFile = 0
$downloadedCount = 0
$skippedCount = 0
$errorCount = 0

# Descargar archivos
foreach ($file in $serverFiles) {
    $currentFile++
    $fileName = Split-Path $file.path -Leaf
    $fileType = Split-Path (Split-Path $file.path -Parent) -Leaf
    
    # Determinar destino
    $destination = switch ($fileType) {
        "mods" { ".\data\mods\$fileName" }
        "datapacks" { ".\data\world\datapacks\$fileName" }
        "resourcepacks" { ".\data\resourcepacks\$fileName" }
        default { $null }
    }
    
    if ($null -eq $destination) {
        Write-Output "[$currentFile/$totalFiles] Saltado: $fileName (tipo desconocido)"
        $skippedCount++
        continue
    }
    
    # Verificar si ya existe
    if (Test-Path $destination) {
        Write-Output "[$currentFile/$totalFiles] Ya existe: $fileName"
        $skippedCount++
        continue
    }
    
    # Descargar
    $url = $file.downloads[0]
    Write-Output "[$currentFile/$totalFiles] Descargando: $fileName ($fileType)"
    
    try {
        Invoke-WebRequest -Uri $url -OutFile $destination -ErrorAction Stop
        $downloadedCount++
    }
    catch {
        Write-Output "  ERROR descargando $fileName : $_"
        $errorCount++
    }
    
    # Pequeña pausa para evitar rate limiting
    if ($currentFile % 10 -eq 0) {
        Start-Sleep -Milliseconds 500
    }
}

Write-Output ""
Write-Output "=== INSTALACIÓN COMPLETA ==="
Write-Output "Descargados: $downloadedCount"
Write-Output "Ya existían: $skippedCount"
Write-Output "Errores: $errorCount"
Write-Output "Total procesados: $totalFiles"
Write-Output ""

# Copiar overrides si existen
if (Test-Path ".\COBBLEVERSE-1.7.2-extracted\overrides") {
    Write-Output "Copiando archivos overrides..."
    
    # Copiar datapacks custom de overrides
    if (Test-Path ".\COBBLEVERSE-1.7.2-extracted\overrides\datapacks") {
        Get-ChildItem ".\COBBLEVERSE-1.7.2-extracted\overrides\datapacks\*" | ForEach-Object {
            Write-Output "  Copiando: $($_.Name)"
            Copy-Item $_.FullName ".\data\world\datapacks" -Force
        }
    }
    
    # Copiar config si existe
    if (Test-Path ".\COBBLEVERSE-1.7.2-extracted\overrides\config") {
        Write-Output "  Copiando configuraciones..."
        if (!(Test-Path ".\data\config")) { New-Item -ItemType Directory -Path ".\data\config" -Force | Out-Null }
        Copy-Item ".\COBBLEVERSE-1.7.2-extracted\overrides\config\*" ".\data\config\" -Recurse -Force
    }
}

Write-Output ""
Write-Output "=== COBBLEVERSE INSTALADO CORRECTAMENTE ==="
Write-Output "Puedes iniciar el servidor con: docker-compose -f docker-compose-cobblemon.yml up -d"
