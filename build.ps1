
@'
<#
.SYNOPSIS
    Compila el controlador TWAIN Canon CanoScan LiDE 20 y genera su instalador.

.DESCRIPTION
    Procedimiento real de compilación:
      1. Compila individualmente los 17 módulos C++ con MinGW-w64 x64.
      2. Enlaza los objetos con TWAINDS.def y FreeImage.lib.
      3. Comprueba arquitectura x64 y exportación DS_Entry.
      4. Publica el controlador en TWAIN_Test conservando el anterior.
      5. Compila CanonLiDE20_Setup.iss con Inno Setup 7.

    SANE y FreeImage NO se recompilan:
      - SANE se distribuye desde sane-win64.
      - FreeImage se enlaza usando la biblioteca precompilada FreeImage.lib.
      - Las DLL de MinGW se distribuyen junto al controlador.

    No instala el controlador en Windows ni modifica el registro.

.PARAMETER TwainOnly
    Compila solamente el controlador TWAIN.

.PARAMETER InstallerOnly
    Genera solamente el instalador usando los archivos existentes.

.EXAMPLE
    .\build.ps1
    .\build.ps1 -TwainOnly
    .\build.ps1 -InstallerOnly
#>

[CmdletBinding()]
param(
    [switch]$TwainOnly,
    [switch]$InstallerOnly
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if ($TwainOnly -and $InstallerOnly) {
    throw "No puedes combinar -TwainOnly y -InstallerOnly."
}

$repo = $PSScriptRoot
$twainRoot = Join-Path $repo "twain-samples\TWAIN-Samples"
$src = Join-Path $twainRoot "Twain_DS_sample01\src"
$common = Join-Path $twainRoot "common"
$external = Join-Path $twainRoot "pub\external"

$buildRoot = Join-Path $repo "TWAIN_Test\build_headless"
$objDir = Join-Path $buildRoot "objects"

$functionalDs = Join-Path $repo "TWAIN_Test\CanoScanLiDE20_funcional.ds"
$iss = Join-Path $repo "CanonLiDE20_Setup.iss"
$installer = Join-Path $repo "Output\CanonLiDE20_Setup.exe"

$doTwain = -not $InstallerOnly
$doInstaller = -not $TwainOnly

# ----------------------------------------------------------------------
# Localizar MinGW-w64 x64 e Inno Setup 7
# ----------------------------------------------------------------------

$mingwPackages = Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Packages"
$mingw = Get-ChildItem $mingwPackages -Directory -Filter "BrechtSanders.WinLibs*" |
    Select-Object -First 1

if (-not $mingw) {
    throw "No se encuentra la instalación WinLibs MinGW-w64."
}

$bin = Join-Path $mingw.FullName "mingw64\bin"
$gxx = Join-Path $bin "g++.exe"
$objdump = Join-Path $bin "objdump.exe"

if (-not (Test-Path $gxx)) {
    throw "No se encuentra g++.exe: $gxx"
}

if (-not (Test-Path $objdump)) {
    throw "No se encuentra objdump.exe: $objdump"
}

$gxxTarget = (& $gxx -dumpmachine).Trim()
if ($LASTEXITCODE -ne 0 -or $gxxTarget -ne "x86_64-w64-mingw32") {
    throw "El compilador no es el MinGW-w64 x64 esperado: $gxxTarget"
}

$iscc = Join-Path $env:LOCALAPPDATA "Programs\Inno Setup 7\ISCC.exe"

if ($doInstaller -and -not (Test-Path $iscc)) {
    $command = Get-Command ISCC.exe -ErrorAction SilentlyContinue
    if ($command) {
        $iscc = $command.Source
    }
    else {
        throw "No se encuentra ISCC.exe de Inno Setup 7: $iscc"
    }
}

# ----------------------------------------------------------------------
# Comprobaciones de los archivos del proyecto
# ----------------------------------------------------------------------

if ($doTwain) {
    $required = @(
        (Join-Path $src "TWAINDS.def"),
        (Join-Path $external "lib\win64\FreeImage.lib"),
        (Join-Path $external "bin\win64\FreeImage.dll"),
        (Join-Path $external "include"),
        (Join-Path $twainRoot "pub\include")
    )

    foreach ($path in $required) {
        if (-not (Test-Path $path)) {
            throw "Falta un archivo o carpeta necesario: $path"
        }
    }

    $files = @(
        (Join-Path $common "CommonTWAIN.cpp"),
        (Join-Path $common "CTiffWriter.cpp"),
        (Join-Path $src "CommonDS.cpp"),
        (Join-Path $src "CScanner_FreeImage.cpp"),
        (Join-Path $src "CTWAINDS_Base.cpp"),
        (Join-Path $src "CTWAINDS_FreeImage.cpp"),
        (Join-Path $src "CTWAINDS_Sample1.cpp"),
        (Join-Path $src "DSMInterface.cpp"),
        (Join-Path $src "NoUI.cpp"),
        (Join-Path $src "TWAIN_UI.cpp"),
        (Join-Path $src "TWAINContainer.cpp"),
        (Join-Path $src "TWAINContainerBool.cpp"),
        (Join-Path $src "TWAINContainerFix32.cpp"),
        (Join-Path $src "TWAINContainerFix32Range.cpp"),
        (Join-Path $src "TWAINContainerFrame.cpp"),
        (Join-Path $src "TWAINContainerInt.cpp"),
        (Join-Path $src "TWAINContainerString.cpp")
    )

    foreach ($file in $files) {
        if (-not (Test-Path $file)) {
            throw "Falta el módulo C++: $file"
        }
    }
}

if ($doInstaller) {
    $installerSources = @(
        $iss,
        $functionalDs,
        (Join-Path $repo "sane-win64\bin\scanimage.exe"),
        (Join-Path $repo "TWAIN_Test\FreeImage.dll"),
        (Join-Path $repo "TWAIN_Test\libgcc_s_seh-1.dll"),
        (Join-Path $repo "TWAIN_Test\libstdc++-6.dll"),
        (Join-Path $repo "TWAIN_Test\libwinpthread-1.dll")
    )

    foreach ($path in $installerSources) {
        if (-not (Test-Path $path)) {
            throw "Falta un archivo necesario para el instalador: $path"
        }
    }
}

# ----------------------------------------------------------------------
# Compilación de los 17 módulos TWAIN
# ----------------------------------------------------------------------

if ($doTwain) {
    Write-Host "`n=== COMPILANDO TWAIN ===" -ForegroundColor Cyan
    Write-Host "Compilador: $gxx"
    Write-Host "Arquitectura: $gxxTarget"

    New-Item -ItemType Directory -Force -Path $objDir | Out-Null

    # Solo se limpia la carpeta exclusiva de objetos de esta compilación.
    Get-ChildItem $objDir -File -Filter "*.o" -ErrorAction SilentlyContinue |
        Remove-Item -Force

    $flags = @(
        "-std=gnu++11",
        "-O2",
        "-DTWH_CMP_MSC",
        "-DTWAIN_HEADLESS_MINGW",
        "-I$src",
        "-I$common",
        "-I$(Join-Path $external 'include')",
        "-I$(Join-Path $twainRoot 'pub\include')"
    )

    foreach ($file in $files) {
        $name = [System.IO.Path]::GetFileNameWithoutExtension($file)
        $obj = Join-Path $objDir "$name.o"

        Write-Host "`n========== Compilando $name ==========" -ForegroundColor Cyan

        & $gxx @flags -c $file -o $obj

        if ($LASTEXITCODE -ne 0) {
            throw "Error compilando el módulo: $file"
        }

        if (-not (Test-Path $obj)) {
            throw "No se ha generado el objeto: $obj"
        }
    }

    $objects = @(
        Get-ChildItem $objDir -File -Filter "*.o" |
        Sort-Object Name |
        ForEach-Object { $_.FullName }
    )

    if ($objects.Count -ne $files.Count) {
        throw "Número incorrecto de objetos: $($objects.Count). Esperados: $($files.Count)."
    }

    # ------------------------------------------------------------------
    # Enlace del controlador TWAIN
    # ------------------------------------------------------------------

    Write-Host "`n=== ENLAZANDO CONTROLADOR ===" -ForegroundColor Cyan

    $def = Join-Path $src "TWAINDS.def"
    $freeImageLib = Join-Path $external "lib\win64\FreeImage.lib"
    $candidate = Join-Path $buildRoot "CanoScanLiDE20.candidate.ds"

    if (Test-Path $candidate) {
        Remove-Item $candidate -Force
    }

    & $gxx -shared @objects $def $freeImageLib "-Wl,--no-undefined" -o $candidate

    if ($LASTEXITCODE -ne 0) {
        throw "Ha fallado el enlace del controlador TWAIN."
    }

    if (-not (Test-Path $candidate)) {
        throw "No se ha generado el controlador candidato."
    }

    if ((Get-Item $candidate).Length -eq 0) {
        throw "El controlador generado está vacío."
    }

    # ------------------------------------------------------------------
    # Validación de arquitectura y exportación
    # ------------------------------------------------------------------

    Write-Host "`n=== VALIDANDO CONTROLADOR ===" -ForegroundColor Cyan

    $format = (& $objdump -f $candidate 2>&1 | Out-String)

    if ($LASTEXITCODE -ne 0) {
        throw "objdump no ha podido inspeccionar el controlador."
    }

    if ($format -notmatch "pei-x86-64|pe-x86-64|i386:x86-64") {
        throw "El controlador generado no parece ser PE de 64 bits: $format"
    }

    $exports = (& $objdump -p $candidate 2>&1 | Out-String)

    if ($LASTEXITCODE -ne 0 -or $exports -notmatch "DS_Entry") {
        throw "No se encuentra la exportación TWAIN DS_Entry."
    }

    Write-Host "Arquitectura x64: correcta" -ForegroundColor Green
    Write-Host "Exportación DS_Entry: correcta" -ForegroundColor Green

    # ------------------------------------------------------------------
    # Publicación segura del controlador funcional
    # ------------------------------------------------------------------

    Write-Host "`n=== PUBLICANDO CONTROLADOR ===" -ForegroundColor Cyan

    $newDs = "$functionalDs.new"
    Copy-Item $candidate $newDs -Force

    if (Test-Path $functionalDs) {
        $backup = "$functionalDs.previous"

        if (Test-Path $backup) {
            $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $backup = "$functionalDs.previous-$stamp"
        }

        Copy-Item $functionalDs $backup
        Write-Host "Versión anterior guardada en: $backup" -ForegroundColor Yellow
    }

    Move-Item $newDs $functionalDs -Force

    $hash = Get-FileHash $functionalDs -Algorithm SHA256

    Write-Host "Controlador publicado: $functionalDs" -ForegroundColor Green
    Write-Host "SHA256: $($hash.Hash)"
}

# ----------------------------------------------------------------------
# Generación del instalador Inno Setup
# ----------------------------------------------------------------------

if ($doInstaller) {
    Write-Host "`n=== GENERANDO INSTALADOR ===" -ForegroundColor Cyan
    Write-Host "Inno Setup: $iscc"

    & $iscc $iss

    if ($LASTEXITCODE -ne 0) {
        throw "Inno Setup ha fallado al generar el instalador."
    }

    if (-not (Test-Path $installer)) {
        throw "No se ha encontrado el instalador esperado: $installer"
    }

    $sizeMb = [math]::Round((Get-Item $installer).Length / 1MB, 2)

    Write-Host "`nInstalador generado correctamente:" -ForegroundColor Green
    Write-Host "$installer ($sizeMb MB)"
}

Write-Host "`n=== PROCESO TERMINADO ===" -ForegroundColor Green
'@ | Set-Content .\build.ps1 -Encoding UTF8
```

**De momento no ejecutes la compilación.** Primero vamos a comprobar que el archivo se ha escrito correctamente y que PowerShell reconoce su sintaxis.

Ejecuta solamente:

```powershell
Get-Item .\build.ps1 | Select-Object FullName, Length
```

Después haremos la comprobación sintáctica y empezaremos con `.\build.ps1 -TwainOnly`, sin generar todavía el instalador.
