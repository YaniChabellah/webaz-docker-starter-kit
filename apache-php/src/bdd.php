<?php 
$host = 'db';
$port = 5432;
$dbname = 'mydb';
$user = 'postgres';
$pass = 'postgres';

// Connexion BDD
$link = pg_connect("host=$host port=$port dbname=$dbname user=$user password=$pass");
Flight::set('db',$link);
?>