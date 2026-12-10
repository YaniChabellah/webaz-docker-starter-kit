//Création de la carte 
var map = L.map('map').setView([48,2],5);

L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
}).addTo(map);

var objetsLayer = L.layerGroup().addTo(map);

//Création des objets

var inventaire = Vue.reactive([]); 
var objets = Vue.reactive([]);

function createObjet(description){
    if(description['type']==="simple"){
        return new Objets(description);
    }
    return "Hello"; 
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
        this.icon = L.icon({
            iconUrl:this.urlIcon, 
            iconSize: [38, 38]
        }); 
        //Il faut aussi faire l'ajout de l'objet à la couche objet
        this.marker = L.marker(this.coordonnees, { icon: this.icon });        
        objetsLayer.addLayer(this.marker); 
        this.marker.on("click",()=>this.onClick());
    }
    
    ajouter_inventaire(){
        inventaire.push(this);
    }
    onClick(){
        this.ajouter_inventaire();
        objetsLayer.removeLayer(this.marker); 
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
        this.ajouter_inventaire();
        objetsLayer.removeLayer(this.marker); 
        this.afficherCode()
    }
}

function commencer(){
    var l_objets = fetch("objets").then(httpRep => httpRep.json()).then(json=>{
            json.forEach((element,index) => {
            createObjet(element); 
        });
    });
}
l = [1,2,3];

//Gestion de la pages
Vue.createApp({
    data() {
        return {
            indice: "",
            objets:objets, 
            inventaire: inventaire,
            triche:false,
            test: "test",
        };
    },
    computed: {
    },
    methods : {
    }
}).mount('#indices_inventaire');

commencer(); 