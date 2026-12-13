//Création de la carte 
var map = L.map('map').setView([48,2],5);

L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19, 
    attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
}).addTo(map);


var objetsLayer = L.layerGroup().addTo(map);


var heat_map = L.tileLayer.wms('http://localhost:8080/geoserver/wms', {
    layers: 'objets', 
    format: 'image/png',
    transparent: true
})
//Création des objets

var inventaire = Vue.reactive([]); 
var objets = Vue.reactive([]);

function commencer(){
    var l_objets = fetch("objets").then(httpRep => httpRep.json()).then(json=>{
            json.forEach((element,index) => {
            createObjet(element); 
        });
    });
}

map.on("zoomend", () => {
    objets.forEach(objet => {
        objet.gererZoom();
    });
});


aTricher=false;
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
        tricher(){
            if(this.triche){
                if(!aTricher){
                    aTricher = true; 
                    alert("Vous venez d'activer le mode triche, votre score ne sera pas comtablilisé.");
                }
                heat_map.addTo(map);
            }else{
                map.removeLayer(heat_map);
            }
        }
    },
    methods : {
    }
}).mount('#indices_inventaire');

commencer(); 