#!/bin/bash

#docker rm -f postgis
#docker run --name postgis -e POSTGRES_PASSWORD=postgres -v /home/mbaez/Proyectos/Konecta/catastro/postgis:/var/lib/postgresql/data -p 45432:5432 -d mdillon/postgis

docker rm -f migrador
#desarrollo localhost
#docker run --name=migrador --link postgis:postgres --add-host="oracle:192.168.20.175" -v /etc/localtime:/etc/localtime:ro -d migrador

#desarrollo red interna
#docker run --name=migrador --add-host="postgres:192.168.11.198" --add-host="oracle:192.168.20.175"

#Desarrollo SNC
#docker run --name=migrador --add-host="postgres:192.168.1.185" --add-host="oracle:192.168.1.175" -v /home/snc/konecta/migrador-postgis/log:/opt/migrador-pentaho/log -v /etc/localtime:/etc/localtime:ro -d migrador-postgis:0.0.1

docker run --name=migrador --add-host="postgres:192.168.1.186" --add-host="oracle:192.168.1.3" -v /home/snc/konecta/migrador-postgis/log:/opt/migrador-pentaho/log -v /etc/localtime:/etc/localtime:ro -d migrador-postgis:0.0.1
