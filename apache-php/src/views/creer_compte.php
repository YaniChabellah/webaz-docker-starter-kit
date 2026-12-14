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
<body>
    <header>
        <div id='logo'><img src='assets/image/icon.png'></div>
        <h1>TROUVE TON JUS</h1> 
        <div><p>Rejoignez nous</p></div>    
    </header>
    <main>
        <div id='creer_compte'>
            <div id='form'>
                <h2>Créez votre compte</h2>
                <form action="" @submit.prevent="creer_compte">
                    <p><label>Pseudo : <input v-model='pseudo' name='pseudo'></label></p>
                    <p><label> Mot de passe : <input v-model='mdp' name='mdp'></label></p>
                    <p><label> Validation mot de passe: <input v-model="valide_mdp" name="mdp"></label></p>
                    <p><button>Creer le compte</button></p>
                </form>
                <p v-if="is_message" id="erreur_creation">{{message}}</p>
                <a href="/"><p>Retourner à la page de connexion</p></a>
            </div>
        </div>
        <div id='wall_of_fame'>
            <h2>WALL OF FAME</h2>
            <ol id='classement'>
                <li id="entete_wall_of_fame"><p>Pseudo</p><p>Score</p></li>
                <li v-for='partie in wall_of_fame'><p>{{partie['pseudo']}}</p><p>{{partie['score']}}</p></li>
            </ol>
        </div>
    </main>
    <script src="assets/js/creer_compte.js"></script>
    <script src="assets/js/wall_of_fame.js"></script>
</body>
</html>