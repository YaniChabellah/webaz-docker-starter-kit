<?php

declare(strict_types=1);
session_start();

require_once 'flight/Flight.php';
require_once 'bdd.php';

Flight::route('/', function() {
    if (isset($_SESSION['pseudo'])){
        Flight::render('accueil');
    }else{
        Flight::render('connexion');
    }
});

Flight::route('/map', function(){
    if(isset($_SESSION['pseudo'])){
        Flight::render('map');
    }else{
        Flight::render('connexion');
    }
    
});

Flight::route('POST /connexion', function () {
    $link = Flight::get('db'); 
    $pseudo = $_POST['pseudo']; 
    $mdp = $_POST['mdp']; 
    
    //echo $sql;
    $query = pg_query_params($link ,"SELECT * FROM users WHERE pseudo=$1 AND mdp=$2",[ $pseudo, $mdp ]);
    $results = pg_fetch_all($query);
    if(sizeof($results)===1){
        //echo 'connexion reussie';
        $_SESSION['pseudo']=$pseudo;
        Flight::json([$pseudo]);
    }else{
        Flight::json([]);
    }
});

Flight::route('/deconnexion', function(){
    $_SESSION=[]; 
    header("Location: http://localhost:1234");
    exit;
});

Flight::route('GET /objets', function(){
    if(isset($_GET['id'])){
        $link = Flight::get('db');
        $id = $_GET['id'];
        $json = file_get_contents("assets/objets/$id.json");
        $objet = json_decode($json, true);
        Flight::json([$objet]);
    }else{
        $link = Flight::get('db');
        $query = pg_query_params($link ,"SELECT id, suivant, type, nom, indice, icon,
        ST_AsGeoJSON(coordonnees)::json AS coordonnees,
        min_zoom, code, id_bloque, fin  FROM objets WHERE id=1",[]);
        $results = pg_fetch_all($query);
        $json = file_get_contents("assets/objets/1.json");
        $objet = json_decode($json, true);
        //print_r($objet);
        Flight::json([$objet]);
    }
});


Flight::start();

?>