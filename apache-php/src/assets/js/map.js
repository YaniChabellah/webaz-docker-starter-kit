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
console.log(objets)