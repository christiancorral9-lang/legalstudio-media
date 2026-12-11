#!/bin/bash
# Coloca la semana 2 de Legal Studio en publicar/ (videos + posts cortos)
cd "$(dirname "$0")/.."
K=../kit/s2posts
put(){ mkdir -p "publicar/$1"; [ -f "$3/final.mp4" ] && cp "$3/final.mp4" "publicar/$1/$2-$3.mp4"; cp "$K/$3-post.txt" "publicar/$1/$2-$3-post.txt"; }
put 2026-12-19-sab 1300 vuelo-retrasado;     put 2026-12-19-sab 2000 no-carcel-deudas
put 2026-12-20-dom 1300 cobranza-abusiva;    put 2026-12-20-dom 2000 no-embargable
put 2026-12-21-lun 1300 sin-testamento;      put 2026-12-21-lun 2000 pension-alimenticia
put 2026-12-22-mar 1300 divorcio-sin-acuerdo; put 2026-12-22-mar 2000 horas-extra
put 2026-12-23-mie 1300 sin-contrato;        put 2026-12-23-mie 2000 periodo-prueba
put 2026-12-24-jue 1300 deposito-renta;      put 2026-12-24-jue 2000 desalojo-juicio
put 2026-12-25-vie 1300 licencia-maternidad; put 2026-12-25-vie 2000 pagare
ls publicar/2026-12-{19,20,21,22,23,24,25}-*/*.mp4 2>/dev/null | wc -l
