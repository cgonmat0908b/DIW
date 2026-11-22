
@echo off
cd /d "%~dp0"

REM Crear la carpeta de salida
if not exist "ej4" mkdir "ej4"

REM Convertir todos los PNG a WebP
if exist "taller-imagenes\*.png" (
    call npx sharp-cli -i "./taller-imagenes/*.png" -o "./ej4/{name}.webp" -f webp -q 80
)

REM Convertir todos los JPG a WebP
if exist "taller-imagenes\*.jpg" (
    call npx sharp-cli -i "./taller-imagenes/*.jpg" -o "./ej4/{name}.webp" -f webp -q 80
)

REM Convertir todos los JPG a AVIF
if exist "taller-imagenes\*.jpg" (
    call npx sharp-cli -i "./taller-imagenes/*.jpg" -o "./ej4/{name}.avif" -f avif -q 65
)

echo Proceso terminado.
pause
