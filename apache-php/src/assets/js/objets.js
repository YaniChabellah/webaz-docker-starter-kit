function createObjet(description){
    var type = description["type"];
    console.log(type);
    if(type==="simple"){
        return new Objets(description);
    }else if(type==="code"){
        return new ObjetCode(description);
    }else if(type==="bloque"){
        return new ObjetBloque(description);
    }else if(type==="bloqueParCode"){
        return new ObjetBloqueParCode(description);
    }
    return "Hello"; 
}

function createObjetById(id){
    var url = "objets?id="+id; 
    fetch(url).then(httpRep => httpRep.json()).then(json=>{
        json.forEach((element,index) => {
            createObjet(element); 
        });
    });
}

class Objets{
    constructor(description){
        this.id = description['id']; 
        this.suivant = description['suivant']; 
        this.nom = description['nom']; 
        this.indice = description['indice']; 
        this.coordonnees=description['coordonnees']; 
        this.min_zoom = description['min_zoom']; 
        this.urlIcon = description['icon'];
        this.fin = description['fin'];
        this.icon = L.icon({
            iconUrl:this.urlIcon, 
            iconSize: [38, 38]
        });
        //Il faut aussi faire l'ajout de l'objet à la couche objet
        this.marker = this.marker = L.geoJSON(this.coordonnees, {  
            pointToLayer: (feature, latlng) => L.marker(latlng, { icon: this.icon })
        });        
        //objetsLayer.addLayer(this.marker); 
        this.gererZoom();
        this.marker.on("click",()=>this.onClick()); 
        objets.push(this);
        console.log("Marker placé");
    }
    supLObjet(){
        var i = objets.findIndex(e=>e===this); 
        objets.splice(i,1);
    }

    ajouter_inventaire(){
        inventaire.push(this);
    }
    callNext(){
        if(this.fin){
            alert("Partie terminée");
        }else if(this.suivant !== null){
            console.log("On appelle les suivant")
            this.suivant.forEach(id =>{
                createObjetById(id);
            });
        }else{
            console.log("Il n'y pas d'objet apres ca");
        }
    }
    onClick(){
        this.ajouter_inventaire();
        objetsLayer.removeLayer(this.marker); 
        this.supLObjet();
        this.callNext(); 
        console.log("Nouvel objet cree");
    }
    gererZoom() {
        if (map.getZoom() >= this.min_zoom) {
            objetsLayer.addLayer(this.marker);
        }else {
            objetsLayer.removeLayer(this.marker);
        }
    }
}


class ObjetCode extends Objets{
    constructor(description){
        super(description); 
        this.code = description["code"]; 
    }
    afficherCode(){
        alert("Le code lié à cet item est " +this.code);
    }
    onClick(){
        super.onClick();
        this.afficherCode();
    }
}

class ObjetBloque extends Objets{
    constructor(description){
        super(description);
        this.id_bloque=description['id_bloque'];
        this.bloqueurAfficher = false
    }
    peutEtreDebloquer(){
        var peut = false;
        inventaire.forEach(obj=>{
            peut = peut || obj.id===this.id_bloque;
        });
        return peut
    }
    onClick(){
        if(this.peutEtreDebloquer()){
            super.onClick();
        }else if(!this.bloqueurAfficher){
            this.bloqueurAfficher=true; 
            createObjetById(this.id_bloque);
        }
        else{
            alert("Vous devez d'abord trouver l'objet ... Suivez les indices.")
        }
    }
}

class ObjetBloqueParCode extends ObjetBloque{
    constructor(description){
        super(description);
        this.code = description['code'];
    }
    onClick(){
        if(this.peutEtreDebloquer()){
            var rep = prompt("Rensigner le code pour debloquer cet item :"); 
            if(rep===this.code){
                super.onClick();
            }else{
                alert("Code incorrect ...");
            }
        }else if(!this.bloqueurAfficher){
            this.bloqueurAfficher=true; 
            createObjetById(this.id_bloque);
        }else{
            alert("Vous devez trouver le code avant ... Suivez les indices.")
        }
    }
}