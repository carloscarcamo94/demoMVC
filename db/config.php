<?php
    /**
     * @version 092024
     * @author Ing. Rodrigo Ortiz, MIR
     * Archivo que define los parametros que serán utilizados en la conexion a la BD
     */

    //Creamos constantes
    define('HOST', 'localhost'); //Definimos el host o servidor de nuestra base de datos MySql
    define('USER', 'root'); //Nombre del usuario propietario de la base de datos
    define('PASS', ''); //Contraseña de conexión a la base de datos
    define('DBNAME', 'universidad'); //Nombre de la base de datos
    define('PORT', 3306); //Puerto donde escucha peticiones el servidor de MySql

    //Creamos un arreglo asociativo
    // $config['host'] = 'localhost'; //Definimos el host o servidor de nuestra base de datos MySql
    // $config['user'] = 'root'; //Nombre del usuario propietario de la base de datos
    // $config['pass'] = ''; //Contraseña de conexión a la base de datos
    // $config['dbname'] = 'universidad'; //Nombre de la base de datos
    // $config['port'] = '3306'; //Puerto donde escucha peticiones el servidor de MySQL
?>