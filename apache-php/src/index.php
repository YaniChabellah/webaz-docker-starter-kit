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
    
    $sql = "SELECT * FROM users WHERE pseudo='$pseudo' AND mdp='$mdp'";
    //echo $sql;
    $query = pg_query($link, $sql);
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
    Flight::render('connexion');
});

Flight::route('/objets', function(){
    $objet = [
        'id'=>1, 
        'suivant'=>2,
        'type'=>'simple' ,
        'nom'=>'Nom', 
        'indice'=>'Cet indice est cool', 
        'icon'=>'assets/image/test.jpg',
        'coordonnees'=>([48,5]),
        'min_zoom'=>0
        ];
    Flight::json([$objet]);
});


Flight::start();

?>