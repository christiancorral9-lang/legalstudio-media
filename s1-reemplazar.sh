#!/bin/bash
# Reemplaza los videos de la semana 1 en publicar/ por la versión con miniatura
cd "$(dirname "$0")/.."
n=0; for f in publicar/2026-12-1[2-8]-*/*.mp4; do b=$(basename "$f" .mp4); v=${b#*-}; [ -f "$v/final.mp4" ] && cp "$v/final.mp4" "$f" && n=$((n+1)); done; echo "$n reemplazados"
# descripciones cortas
m=0; for f in publicar/2026-12-1[2-8]-*/*-post.txt; do b=$(basename "$f" -post.txt); v=${b#*-}; [ -f "../kit/s1short/$v-post.txt" ] && cp "../kit/s1short/$v-post.txt" "$f" && m=$((m+1)); done; echo "$m descripciones"
