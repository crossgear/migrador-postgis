FROM java:jre

MAINTAINER maximiliano.baez@konecta.com.py

ENV PDI_RELEASE=6.1 \
    PDI_VERSION=6.1.0.1-196 \
    PDI_HOME=/opt/pentaho-di \
    KETTLE_HOME=/pentaho-di \
    DA_PATH=/opt/migrador-pentaho
#Se descarga el Data integration de pentho
RUN curl -L -o /tmp/pdi-ce-${PDI_VERSION}.zip \
      http://downloads.sourceforge.net/project/pentaho/Data%20Integration/${PDI_RELEASE}/pdi-ce-${PDI_VERSION}.zip && \
    unzip -q /tmp/pdi-ce-${PDI_VERSION}.zip -d $PDI_HOME && \
    rm /tmp/pdi-ce-${PDI_VERSION}.zip

#RUN apt-get update && apt-get -y upgrade
#RUN apt-get -y install cron postgresql postgresql-contrib vim

#Se instala el driver de oracle
RUN  curl -L -o /tmp/ojdbc6.jar.zip http://www.java2s.com/Code/JarDownload/ojdbc6/ojdbc6.jar.zip && \
    unzip -q /tmp/ojdbc6.jar.zip -d $PDI_HOME/data-integration/lib

RUN curl -L -o /tmp/pentaho-gis.zip https://github.com/atolcd/pentaho-gis-plugins/releases/download/v1.2.1/pentaho-gis-plugins-1.2.1-bin-5.zip && unzip /tmp/pentaho-gis.zip -d $PDI_HOME/data-integration/plugins

ENV PATH=$PDI_HOME/data-integration:$PATH
RUN mkdir -p $KETTLE_HOME/.kettle && mkdir -p /root/.kettle
#Copia el archivo que tiene las configuraciones de las base de datos y correos para el pentaho
COPY ./properties/kettle.properties $KETTLE_HOME/.kettle/
COPY ./properties/kettle.properties /root/.kettle/
# se copia el archivo que es utilizado para la autenticación con postgres

#COPY ./properties/.pgpass /root/
#RUN chmod 0600 /root/.pgpass
RUN chmod 777 -R /root/.kettle
# se crea el directrio
RUN mkdir -p $DA_PATH

RUN rm -rf /etc/apt/sources.list.d/*
COPY ./resources/source.list /etc/apt/sources.list
RUN apt-get update -y
#RUN apt-get upgrade -y
RUN apt-get install -y --force-yes vim curl unzip git cron python


#Copia los scripts que corren al inicio
COPY ./script /opt/migrador-pentaho

#Copia la programación para el cron
ADD ./properties/crontab /var/spool/cron/crontabs/root
#permisos de ejecucion al cron
RUN chmod 0644 /var/spool/cron/crontabs/root
RUN touch /var/log/cron.log

#Copia los directorios que contienen los jobs y los etls
COPY ./job $DA_PATH/job
COPY ./etl $DA_PATH/etl
RUN mkdir $DA_PATH/log

RUN chmod +x /opt/migrador-pentaho/etl-start.sh
WORKDIR $DA_PATH
ENV PENTAHO_DI_JAVA_OPTIONS "-Xms1024m -Xmx2048m -XX:MaxPermSize=256m -Duser.timezone=America/Asuncion"

#RUN apt-get install -y --force-yes 

COPY ./server $DA_PATH/server
RUN mkdir -p $DA_PATH/server/log
#Corre el script en el ENTRYPOINT
WORKDIR $DA_PATH/server
CMD python app.py
#Corre el script en el ENTRYPOINT
#CMD cron && tail -f /var/log/cron.log
