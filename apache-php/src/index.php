<?php

declare(strict_types=1);
session_start();

require_once 'flight/Flight.php';
require_once 'bdd.php';

//Gestion des pages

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

Flight::route('GET /creer_compte',function(){
    Flight::render('creer_compte');
});

//Gestion des comptes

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

Flight::route('POST /creer_compte', function(){
    $pseudo = $_POST["pseudo"]; 
    $mdp = $_POST["mdp"]; 
    $link = Flight::get('db');
    $query = pg_query_params($link ,"SELECT * FROM users WHERE pseudo=$1",[ $pseudo]);
    $results = pg_fetch_all($query);
    if(sizeof($results)===0){
        pg_query_params($link ,"INSERT INTO users (pseudo, mdp) VALUES($1, $2)",[$pseudo,$mdp]);
        Flight::json(true);
    }else{
        Flight::json(false);
    }
});

//Gestion des objets

Flight::route('GET /objets', function(){
    if(isset($_GET['id'])){
        $link = Flight::get('db');
        $query = pg_query_params($link ,"SELECT id, to_json(suivant) as suivant, type, nom, indice, icon,
        ST_AsGeoJSON(coordonnees)::json AS coordonnees,
        min_zoom, code, id_bloque, fin  FROM objets WHERE id=$1",[$_GET['id']]);
        $results = pg_fetch_all($query);
        foreach ($results as &$objet) {
            $objet['coordonnees'] = json_decode($objet['coordonnees']);
            $objet['suivant'] = $objet['suivant'] === null ? null : json_decode($objet['suivant']);
            $objet['fin'] = $objet['fin'] === 't';
        }
        unset($objet);
        Flight::json($results);
    }else{
        $link = Flight::get('db');
        $query = pg_query_params($link ,"SELECT id, to_json(suivant) as suivant, type, nom, indice, icon,
        ST_AsGeoJSON(coordonnees)::json AS coordonnees,
        min_zoom, code, id_bloque, fin  FROM objets WHERE id=1",[]);
        $results = pg_fetch_all($query);
        foreach ($results as &$objet) {
            $objet['coordonnees'] = json_decode($objet['coordonnees']);
            $objet['suivant'] = $objet['suivant'] === null ? null : json_decode($objet['suivant']);
            $objet['fin'] = $objet['fin'] === 't';
        }
        unset($objet);
        Flight::json($results);
    }
});

//wall of fame
Flight::route("/wall_of_fame", function(){
    $link = Flight::get('db'); 
    $query = pg_query_params($link,"SELECT * FROM parties ORDER BY score DESC LIMIT 10",[]);
    $results = pg_fetch_all($query); 
    Flight::json($results);
});


Flight::start();

?>