Vue.createApp({
    data() {
        return {
            wall_of_fame : [],
        };
    },
    mounted(){
        fetch("wall_of_fame").then(rep=>rep.json()).then(json=>this.wall_of_fame=json);
    },
    computed: {
    },
    methods : {
        
    }
}).mount('#wall_of_fame');