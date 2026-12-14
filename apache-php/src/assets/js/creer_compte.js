Vue.createApp({
    data() {
        return {
            pseudo : "", 
            mdp : "",
            valide_mdp : "",
            is_message: false, 
            message : "", 
        };
    },
    computed: {
    },
    methods : {
        creer_compte(){
            if(this.pseudo ==="" || this.mdp === "" || this.valide_mdp === ""){
                this.is_message = true; 
                this.message = "Merci de remplir tous les cases";
            }else if(this.mdp !== this.valide_mdp){
                this.is_message = true; 
                this.message = "Les deux mots de passe doivent être les mêmes";  
            }else{
                let donnees = new FormData();
                donnees.append('pseudo', this.pseudo);
                donnees.append('mdp', this.mdp);
                fetch('creer_compte', {
                    method : 'post', 
                    body : donnees
                }).then(
                    reponseHttp => reponseHttp.json()
                ).then(
                    json =>{
                        if(json){
                            alert("Compte créé avec succés. Vous pouvez retourner à la page de connexion.");
                        }else{
                            this.is_message = true; 
                            this.message = "Ce pseudo est malheuresement déjà utilisé"; 
                        }
                    }
                );
            }
        },
    }
}).mount('#creer_compte');