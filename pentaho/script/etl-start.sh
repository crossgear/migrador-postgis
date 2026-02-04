#!/bin/bash
###############################################################################################################################
# Migrador de oracle a postgis
# Este script tiene como objetivo realizar las validaciones correspondientes para la posterior ejecucion del
# job de pentaho que se encarga de realizar la migracion de datos.
#
# Maximiliano Baez<maxibaezpy@gmail.com>
# Fecha:14 noviembre 2017
# Fecha:25 marzo 2021
# Version: 2
################################################################################################################################

BASH_ARGS=$1

#Directorio que contiene jobs, etls, log
CATASTRO_FOLDER="/opt/migrador-pentaho/"

#Directorio que contiene los jobs
ARCHIVOS_PATH_PENTAHO="${CATASTRO_FOLDER}job/"
#Directorio que contiene los ETLs
ARCHIVOS_PATH_ETL="${CATASTRO_FOLDER}etl/"

#Path del job principal

PENTAHO_JOB_CRON='job_principal.kjb'
PENTAHO_JOB_ALL='job_view.kjb'
PENTAHO_JOB_CURRENT=$PENTAHO_JOB_CRON

if [ -n "$BASH_ARGS" ]; then
    PENTAHO_JOB_CURRENT=$PENTAHO_JOB_ALL
fi

PENTAHO_JOB="${ARCHIVOS_PATH_PENTAHO}${PENTAHO_JOB_CURRENT}"
PID_FILE="${CATASTRO_FOLDER}${PENTAHO_JOB_CURRENT}.running"

#Directorio que contiene los logs
LOG_PATH="${CATASTRO_FOLDER}log/"
LOG_DIR="${LOG_PATH}$(date +%Y-%m-%d)";
mkdir -p $LOG_PATH
mkdir -p  $LOG_DIR
#log diario, escribe un archivo
LOG_NAME="migrador_$(date +%Y-%m-%d\ %H_%M)"
LOG_FILE="${LOG_DIR}/${LOG_NAME}.log"
#log por proceso
LOG_TMP="${LOG_DIR}/tmp.log"


logger () {
   echo "[$(date +%Y-%m-%d\ %H:%M:%S)] $1"
   echo "[$(date +%Y-%m-%d\ %H:%M:%S)] $1" >> "$LOG_FILE"
}

# se verifica si existe un proceso corriendo actualmente
if [ -f "$PID_FILE" ]; then
    logger "ERROR: Existe una instancia corriendo.."
    exit 1;
else
   touch $PID_FILE;
fi


# se sobrescribe la variable de entorno del pentho para que setee el timezone correcto
PENTAHO_DI_JAVA_OPTIONS="-Xms1024m -Xmx2048m -XX:MaxPermSize=256m -Duser.timezone=America/Asuncion"


# inicia el script
logger "Iniciando el migrador de oracle a postgis."
logger "Validando el job principal $PENTAHO_JOB"


#Si existe el job
if [ -f "$PENTAHO_JOB" ]; then

    logger "Inciando job de SNC $PENTAHO_JOB"
    #OBS: este script se dispara desde un crontab, por lo que no se puede utilizar directorios
    # relativos del pentaho, se utiliza el full path para que se ejecute correctamente.
    # NO CAMBIAR LA SIGUIENTE LINEA
    /opt/pentaho-di/data-integration/kitchen.sh -file=$PENTAHO_JOB -level=Error > $LOG_TMP

    logger "Escribiendo el resultado de la operacion..."
    logger "=============================================================================="
    #Se copia el log de este proceso al log general
    cat "$LOG_TMP" >> "$LOG_FILE"
    error=`grep -iE "error etl" $LOG_TMP`
    logger "=============================================================================="
    logger "Verificando el resultado de la operacion : ${error}"
    #se elimina el log temporal
    rm $LOG_TMP

    if [ ${#error} -gt 0 ]
    then
        logger "Error en el job, consulte el log: ${LOG_FILE}"
        rm $PID_FILE
        exit 1
    else
        logger "Job finalizado correctamente"
    fi
else
        logger "ERROR:No existe el directorio de archivos de Jobs Pentaho"
        rm $PID_FILE
        exit 1;
fi

rm $PID_FILE
logger "Fin del proceso."
