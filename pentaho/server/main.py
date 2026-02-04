#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Capa que implementa la lógica de negocios
@autor Maximiliano Báez
@contact mbaez
"""
import subprocess
import json
class Terminal :
    """
    Clase encargada de interactuar con el SO para ejecutar los comandos o invocar
    a shell script.
    """
    @property
    def out(self):
        """
        Salida o valor de retorno del comando ejecutado
        """
        return self.__out

    def __init__(self):
        self.__out = ""
        self.__err = ""

    def run(self, command):
        """
        Ejectua un comando del sistema operativo.
        
        @type  command: String[]
        @param command: El comando del sistema operativo a ejecutar
        """
        p = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, close_fds=True, universal_newlines=True)
        self.__out, self.__err = p.communicate()
        
    def __str__(self):
        __json={}
        __list =[]
        __type =""
        __len, __start, __start2 = 0, 0, 0
        for  line in self.out.split("\n") :
            if line.startswith("["):
                __len = line.find(":");
                __start = 1
                __start2 = line.find("]") + 2
                __type = 'accion'
            else:
                __len, __start, __start2 = 0, 0, 0
                __type = 'respuesta'
            
            # se añaden los elementos al list
            __list.append({
                'type' : __type,
                'fecha': line[__start:__len],
                'evento': line[__start2:]
            });
            
        __json["list"] = __list;
        return json.dumps(__json);

class Pentaho :
    """
    Clase encargada de implementa la logica para correr los etls
    """ 
    @property
    def config(self):
        """
        Diccionario de las configuraciones de la app que se encuentran en 
        application.ini
        """
        return self.__config
    @property
    def terminal(self):
        """
        Permite ejecutar comandos del sistema operativo
        """
        return self.__terminal
    def __init__(self, config):
        self.__terminal = Terminal()
        self.__config = config
        
    def start(self, job_name):
        self.terminal.run(["bash", self.config.get("app.script"), job_name])

    def __str__(self):
        return str(self.terminal)
