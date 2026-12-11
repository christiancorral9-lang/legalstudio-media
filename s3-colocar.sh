#!/bin/bash
# Coloca la semana 3 de Legal Studio en publicar/ (videos + posts cortos)
cd "$(dirname "$0")/.."
K=../kit/s3posts
put(){ mkdir -p "publicar/$1"; [ -f "$3/final.mp4" ] && cp "$3/final.mp4" "publicar/$1/$2-$3.mp4"; cp "$K/$3-post.txt" "publicar/$1/$2-$3-post.txt"; }
put 2026-12-26-sab 1300 devolucion-regalos;   put 2026-12-26-sab 2000 compras-no-llegaron
put 2026-12-27-dom 1300 cargo-no-reconocido;  put 2026-12-27-dom 2000 cancelar-suscripcion
put 2026-12-28-lun 1300 salario-minimo-2027;  put 2026-12-28-lun 2000 imss-alta
put 2026-12-29-mar 1300 incapacidad-imss;     put 2026-12-29-mar 2000 reduccion-sueldo
put 2026-12-30-mie 1300 renuncia-con-causa;   put 2026-12-30-mie 2000 acoso-laboral
put 2026-12-31-jue 1300 home-office-gastos;   put 2026-12-31-jue 2000 desconexion-digital
put 2027-01-01-vie 1300 contrato-verbal;      put 2027-01-01-vie 2000 boletos-cancelados
ls publicar/2026-12-{26,27,28,29,30,31}-*/*.mp4 publicar/2027-01-01-*/*.mp4 2>/dev/null | wc -l
