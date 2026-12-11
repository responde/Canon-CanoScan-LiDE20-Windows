# Canon CanoScan LiDE 20 — Controlador TWAIN para Windows

Controlador TWAIN de 64 bits para recuperar el funcionamiento del escáner **Canon CanoScan LiDE 20** en Windows 10 y Windows 11.

El proyecto integra el backend SANE con un controlador TWAIN propio para permitir que aplicaciones compatibles con TWAIN puedan utilizar el escáner.
basado en https://github.com/3Visualcode/ScannerCanoScan

## Estado del proyecto

**Funcionamiento comprobado con NAPS2.**

Se ha verificado que el Canon CanoScan LiDE 20 puede:

- Escanear en color y en blanco y negro.
- Utilizar distintas resoluciones.
- Trabajar con distintos formatos de salida disponibles en NAPS2.
- Cerrar y volver a abrir NAPS2 y continuar escaneando sin reiniciar Windows.

La integración TWAIN + SANE ha sido probada con el escáner físico Canon CanoScan LiDE 20.

## Componentes

El proyecto incluye:

- **Controlador TWAIN:** fuente de datos TWAIN de 64 bits para el Canon LiDE 20.
- **SANE:** motor de escaneo y backend necesario para comunicarse con el dispositivo.
- **scanimage.exe:** herramienta de SANE utilizada para realizar los escaneos.
- **Dependencias:** bibliotecas necesarias para ejecutar el controlador y SANE en Windows.
- **Instalador:** script de Inno Setup para instalar y configurar los componentes.

## Requisitos

- Windows 10 o Windows 11 de 64 bits.
- Escáner Canon CanoScan LiDE 20 conectado por USB.
- Una aplicación compatible con TWAIN, como [NAPS2](https://www.naps2.com/).

## Instalación

El proyecto incluye el script `CanonLiDE20_Setup.iss`, utilizado para generar el instalador.

El instalador realiza las siguientes operaciones:

1. Instala el entorno SANE en la carpeta del programa.
2. Instala el controlador TWAIN `CanoScanLiDE20.ds` en la carpeta de controladores TWAIN de 64 bits de Windows.
3. Copia las bibliotecas necesarias.
4. Añade la carpeta de SANE al PATH del sistema.
5. Configura la variable `SCANNERCANOSCAN_SCANIMAGE` con la ruta de `scanimage.exe`.

La instalación requiere permisos de administrador.

**Nota:** el repositorio contiene los archivos fuente y el script del instalador. El ejecutable del instalador generado se conserva fuera del repositorio y no está incluido actualmente como descarga.

## Utilización

Una vez instalado:

1. Conecta el Canon CanoScan LiDE 20 por USB.
2. Abre NAPS2 u otra aplicación compatible con TWAIN.
3. Selecciona el origen de escaneo Canon CanoScan LiDE 20.
4. Configura el modo de color, resolución y formato.
5. Inicia el escaneo.

## Estructura del proyecto

| Carpeta o archivo | Descripción |
|---|---|
| `TWAIN_Test/` | Controlador TWAIN y bibliotecas necesarias. |
| `sane-win64/` | Entorno SANE para Windows de 64 bits. |
| `twain-samples/` | Código fuente de referencia y modificaciones del controlador TWAIN. |
| `twain-sane/` | Herramientas y pruebas auxiliares de integración con SANE. |
| `licenses/` | Fuentes y documentación de licencias de componentes de terceros. |
| `scanner_app.py` | Aplicación auxiliar del proyecto. |
| `CanonLiDE20_Setup.iss` | Script de Inno Setup para generar el instalador. |
| `DEVELOPMENT.md` | Información adicional para desarrollo. |
| `THIRD-PARTY-NOTICES.md` | Avisos y licencias de terceros. |

## Desarrollo

El código fuente del proyecto se encuentra en este repositorio:

https://github.com/responde/Canon-CanoScan-LiDE20-Windows

Para generar el instalador se necesita Inno Setup y la estructura completa de archivos del proyecto.

El script de instalación es `CanonLiDE20_Setup.iss`.

## Compatibilidad

La compatibilidad confirmada corresponde al **Canon CanoScan LiDE 20**.

No se garantiza el funcionamiento con otros modelos de escáner Canon o de otros fabricantes.

## Licencias

El proyecto incorpora componentes de terceros, entre ellos SANE y código de referencia TWAIN.

Se incluyen los archivos de licencia y avisos correspondientes:

- `LICENSE`
- `THIRD-PARTY-NOTICES.md`
- `licenses/`

Antes de redistribuir los componentes compilados, deben respetarse las condiciones de sus respectivas licencias.

## Objetivo

Recuperar la utilidad de un escáner Canon CanoScan LiDE 20 antiguo en sistemas Windows actuales mediante una integración TWAIN y SANE.
### Compilación

El proyecto incluye el script `build.ps1` para automatizar la compilación del controlador TWAIN y la generación del instalador.

**Herramientas necesarias:**

- Windows 10 o Windows 11 de 64 bits.
- MinGW-w64 de 64 bits, con compilador `g++`.
- Inno Setup 7 para generar el instalador.

**Compilar el controlador TWAIN:**

```powershell
.\build.ps1 -TwainOnly
```

**Generar el instalador:**

```powershell
.\build.ps1 -InstallerOnly
```

El instalador generado se guarda en:

```text
Output\CanonLiDE20_Setup.exe
```

El script permite compilar el controlador y generar el instalador por separado. No recompila las dependencias de SANE ni FreeImage.

La compilación del controlador valida la arquitectura x64 y la exportación TWAIN `DS_Entry`. Estas comprobaciones no sustituyen las pruebas de funcionamiento con el escáner físico.
