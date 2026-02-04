#!/bin/bash
# crontab /etc/cron.d/crontab
# sh /opt/pentaho/scripts/run.sh 
nohup bash $DA_PATH/script-catastro.sh &
tail -f nohup.out