#!/bin/bash
# Coloca la semana 4 de Legal Studio en publicar/ (videos + posts cortos)
cd "$(dirname "$0")/.."
K=../kit/s4posts
put(){ mkdir -p "publicar/$1"; [ -f "$3/final.mp4" ] && cp "$3/final.mp4" "publicar/$1/$2-$3.mp4"; cp "$K/$3-post.txt" "publicar/$1/$2-$3-post.txt"; }
put 2027-01-02-sab 1300 dias-festivos-2027;      put 2027-01-02-sab 2000 cuenta-inactiva
put 2027-01-03-dom 1300 precio-exhibido;         put 2027-01-03-dom 2000 cobro-tarjeta
put 2027-01-04-lun 1300 propina-voluntaria;      put 2027-01-04-lun 2000 repep-llamadas
put 2027-01-05-mar 1300 constancia-laboral;      put 2027-01-05-mar 2000 vacaciones-vencidas
put 2027-01-06-mie 1300 prima-dominical;         put 2027-01-06-mie 2000 descanso-trabajado
put 2027-01-07-jue 1300 certificado-no-embarazo; put 2027-01-07-jue 2000 buro-credito
put 2027-01-08-vie 1300 derechos-arco;           put 2027-01-08-vie 2000 portabilidad-celular
ls publicar/2027-01-0{2,3,4,5,6,7,8}-*/*.mp4 2>/dev/null | wc -l
