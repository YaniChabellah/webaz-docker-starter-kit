Vue.createApp({
    data() {
        return {
            indice: "",
        };
    },
    computed: {
    },
    methods : {
    }
}).mount('#app');

var map = L.map('map').setView([48,2],5)



L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="http://www.openstreetmap.org/copyright">OpenStreetMap</a>'
}).addTo(map);