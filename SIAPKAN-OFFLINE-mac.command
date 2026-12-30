#!/bin/bash
# Jalankan SEKALI saat ada internet. Mengunduh pustaka 3D (three.js r147) dan font Archivo ke folder ini.
cd "$(dirname "$0")" || exit 1
mkdir -p lib fonts
B="https://cdn.jsdelivr.net/npm/three@0.147.0"
F="https://cdn.jsdelivr.net/npm/@fontsource/archivo@5/files"
ok=1
get(){ echo "Mengunduh $2"; curl -fsSL -o "$2" "$1" || { echo "  GAGAL: $1"; ok=0; }; }
get "$B/build/three.min.js" lib/three.min.js
get "$B/examples/js/controls/OrbitControls.js" lib/OrbitControls.js
get "$B/examples/js/geometries/RoundedBoxGeometry.js" lib/RoundedBoxGeometry.js
get "$B/examples/js/environments/RoomEnvironment.js" lib/RoomEnvironment.js
for w in 400 600 800; do get "$F/archivo-latin-$w-normal.woff2" "fonts/archivo-latin-$w-normal.woff2"; done
echo
if [ $ok = 1 ]; then echo "SELESAI. Folder ini sekarang bisa dipakai offline dan siap di-upload ke hosting."; else echo "Ada file yang gagal diunduh. Periksa internet lalu jalankan lagi."; fi
read -p "Tekan Enter untuk menutup..." _
