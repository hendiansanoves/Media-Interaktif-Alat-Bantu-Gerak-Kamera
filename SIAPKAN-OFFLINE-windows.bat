@echo off
rem Jalankan SEKALI saat ada internet. Mengunduh pustaka 3D (three.js r147) dan font Archivo ke folder ini.
cd /d "%~dp0"
if not exist lib mkdir lib
if not exist fonts mkdir fonts
set B=https://cdn.jsdelivr.net/npm/three@0.147.0
set F=https://cdn.jsdelivr.net/npm/@fontsource/archivo@5/files
curl -fsSL -o lib\three.min.js %B%/build/three.min.js
curl -fsSL -o lib\OrbitControls.js %B%/examples/js/controls/OrbitControls.js
curl -fsSL -o lib\RoundedBoxGeometry.js %B%/examples/js/geometries/RoundedBoxGeometry.js
curl -fsSL -o lib\RoomEnvironment.js %B%/examples/js/environments/RoomEnvironment.js
curl -fsSL -o fonts\archivo-latin-400-normal.woff2 %F%/archivo-latin-400-normal.woff2
curl -fsSL -o fonts\archivo-latin-600-normal.woff2 %F%/archivo-latin-600-normal.woff2
curl -fsSL -o fonts\archivo-latin-800-normal.woff2 %F%/archivo-latin-800-normal.woff2
echo.
echo SELESAI. Periksa folder lib (4 file) dan fonts (3 file .woff2).
pause
