<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trouve ton jus</title>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" integrity="sha256-p4NxAoJBhIIN+hmNHrzRCf9tD/miZyoHS5obTRR9BMY=" crossorigin=""/>
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
    <link rel="stylesheet" href="assets/css/map.css">
    <script src="https://cdn.jsdelivr.net/npm/vue"></script>
    <link rel='icon' href='assets/image/icon.png'>
</head>
<body id='app'>
    <header>
        <div id='logo'><img src='assets/image/icon.png'></div>
        <h1>TROUVE TON JUS</h1>
        <div id='pseudo'>Pseudo</div>   
    </header>
    <div id='map'></div>
    <div id='indices_inventaire'>
        <div id='indices'>
            <h2>Indices</h2>
        </div>
        <div id='inventaire'>
            <h2>Inventaire</h2>

        </div>
    </div>

    <script src="assets/js/map.js"></script>
</body>
</html>