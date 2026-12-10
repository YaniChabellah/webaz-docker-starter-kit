Vue.createApp({
    data() {
        return {
            pseudo : "", 
            mdp : "",
        };
    },
    computed: {
    },
    methods : {
        connexion(){
            let donnees = new FormData();
            donnees.append('pseudo', this.pseudo);
            donnees.append('mdp', this.mdp);
            fetch('connexion', {
                method : 'post', 
                body : donnees
            }).then(
                reponseHttp => reponseHttp.json()
            ).then(
                json =>{
                    if (json.length ===1){
                        window.location.replace("http://localhost:1234");
                    }else{
                        alert("Connexion echouée ...");
                    }
                }
            )
        },
    }
}).mount('#connexion');