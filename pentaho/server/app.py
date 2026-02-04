#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Capa de servicios
@autor Maximiliano Báez
"""
from bottle import Bottle, route, run, request, HTTPResponse, static_file, abort, HTTPError
from main import *
import json
import sys, time

# se configura instancia la aplicación
app = Bottle()
if len(sys.argv) == 2:
    ini_file = sys.argv[1]
else :
    ini_file= "application.ini"

# Load configuration from a json file
app.config.load_config(ini_file)
app.config["app.ini"] = ini_file

def log(event):
    filename = app.config.get("app.log_file")
    filename += time.strftime("-%Y-%m-%d.log")
    log_file = open(filename,"a+")
    kargs = {}
    kargs["timestamp"] = time.strftime("%A %d %m %Y %X")
    kargs["event"] = event
    _str_tmp = "[{timestamp}] {event}\n".format(**kargs)
    #se imprime el log en el stderr y el el archivo
    sys.stderr.write(_str_tmp)
    log_file.write(_str_tmp)
    #se cierra el archivo
    log_file.close()
#se establece cual será el log del sistema
app.config["server.log"]=log

@app.get('/test')
def test():
    return "ok"

@app.post('/start')
def deploy():
    try :
        job_name = request.json.get('name')
        log("Ejecutando el script...")
        mb = Pentaho(app.config)
        mb.start(job_name)
        return str(mb)
    
    except IOError,ioe:
        log_str ="Error al escribir en el log" +str(ioe)
        return abort(500, log_str)
    except :
        log_str ="Unexpected error:"+str(sys.exc_info()[0])
        log(log_str)
        return abort(500, log_str)

@app.route('/404')
def error():
    return abort(404)

try :
    log( str(app.config))
except IOError,ioe:
        print "Error al escribir en el log " +str(ioe)
        exit(1)

app.run(host=app.config.get("app.host"), port=app.config.get("app.port"), debug=False)
