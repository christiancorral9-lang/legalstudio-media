#!/bin/bash
# Coloca la semana 5 de Legal Studio en publicar/ (videos + posts cortos)
cd "$(dirname "$0")/.."
K=../kit/s5posts
put(){ mkdir -p "publicar/$1"; [ -f "$3/final.mp4" ] && cp "$3/final.mp4" "publicar/$1/$2-$3.mp4"; cp "$K/$3-post.txt" "publicar/$1/$2-$3-post.txt"; }
put 2027-01-09-sab 1300 retiro-afore-desempleo; put 2027-01-09-sab 2000 beneficiarios-cuenta
put 2027-01-10-dom 1300 auto-usado-repuve;      put 2027-01-10-dom 2000 fraude-llamada-banco
put 2027-01-11-lun 1300 conciliacion-laboral;   put 2027-01-11-lun 2000 profedet-gratis
put 2027-01-12-mar 1300 trabajadoras-hogar;     put 2027-01-12-mar 2000 permiso-luto
put 2027-01-13-mie 1300 negar-servicio;         put 2027-01-13-mie 2000 robo-identidad
put 2027-01-14-jue 1300 pension-viudez;         put 2027-01-14-jue 2000 despido-por-whatsapp
put 2027-01-15-vie 1300 cobro-deuda-familiar;   put 2027-01-15-vie 2000 renta-sin-contrato
ls publicar/2027-01-09-*/*.mp4 publicar/2027-01-1{0,1,2,3,4,5}-*/*.mp4 2>/dev/null | wc -l
