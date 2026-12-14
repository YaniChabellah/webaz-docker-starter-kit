<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel='stylesheet' href='assets/css/style.css'>
    <link rel='icon' href='assets/image/icon.png'>
    <title>Trouve ton jus</title>
    <script src="https://cdn.jsdelivr.net/npm/vue"></script>
</head>
<body id='app'>
    <header>
        <div id='logo'><img src='assets/image/icon.png'></div>
        <h1>TROUVE TON JUS</h1> 
        <div><p><?php echo $_SESSION['pseudo'];?></p></div>    
    </header>
    <main>
        <div id='connexion'>
            <div id='jouer'>
                <p><a href='map'><button>JOUER</button></a></p>
                <p><a href='deconnexion'>Se déconnecter</a></p>
            </div>
        </div>
        <div id='wall_of_fame'>
            <h2>WALL OF FAME</h2>
            <ol id='classement'>
                <li v-for='partie in wall_of_fame'><p>{{partie['pseudo']}}</p><p>{{partie['score']}}</p></li>
            </ol>
        </div>
    </main>
    <script src="assets/js/wall_of_fame.js"></script>
</body>
</html>