#!/bin/bash
# Coloca la semana 6 de Legal Studio en publicar/ (videos + posts cortos)
cd "$(dirname "$0")/.."
K=../kit/s6posts
put(){ mkdir -p "publicar/$1"; [ -f "$3/final.mp4" ] && cp "$3/final.mp4" "publicar/$1/$2-$3.mp4"; cp "$K/$3-post.txt" "publicar/$1/$2-$3-post.txt"; }
put 2027-01-16-sab 1300 modalidad-40;          put 2027-01-16-sab 2000 semanas-pension-2027
put 2027-01-17-dom 1300 ahorro-infonavit;      put 2027-01-17-dom 2000 seguro-desempleo-cdmx
put 2027-01-18-lun 1300 outsourcing-prohibido; put 2027-01-18-lun 2000 ptu-quien-recibe
put 2027-01-19-mar 1300 licencia-hijos-cancer; put 2027-01-19-mar 2000 herencia-deudas
put 2027-01-20-mie 1300 vecino-ruido;          put 2027-01-20-mie 2000 testamento-notario
put 2027-01-21-jue 1300 accidente-transito;    put 2027-01-21-jue 2000 fotocivicas
put 2027-01-22-vie 1300 pago-minimo;           put 2027-01-22-vie 2000 cancelar-tarjeta
ls publicar/2027-01-1{6,7,8,9}-*/*.mp4 publicar/2027-01-2{0,1,2}-*/*.mp4 2>/dev/null | wc -l
