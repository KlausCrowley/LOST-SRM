<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Map View - Lost@SRM</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Leaflet CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.7.1/dist/leaflet.css" />
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --dark-bg: #1a1a1a;
            --container-bg: #2c2c2c;
            --text-primary: #e0e0e0;
            --text-secondary: #a0a0a0;
            --accent-color: #00FFC6;
            --accent-hover: #00e6b2;
        }
        body {
            background-color: var(--dark-bg);
            color: var(--text-primary);
            font-family: 'Poppins', sans-serif;
            display: flex;
            flex-direction: column;
            height: 100vh;
            margin: 0;
        }
        .navbar {
            background-color: var(--container-bg);
            box-shadow: 0 2px 4px rgba(0,0,0,0.5);
            flex-shrink: 0;
        }
        .navbar-brand {
            color: var(--accent-color) !important;
            font-weight: bold;
        }
        .main-content {
            display: flex;
            flex-grow: 1;
            overflow: hidden;
        }
        .sidebar {
            width: 350px;
            background-color: var(--container-bg);
            padding: 1.5rem;
            overflow-y: auto;
            flex-shrink: 0;
            border-right: 1px solid #444;
        }
        .sidebar h2 {
            color: var(--text-primary);
            font-weight: 300;
            margin-bottom: 1.5rem;
        }
        .spot-item {
            padding: 1rem;
            margin-bottom: 1rem;
            background-color: #383838;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.2s, transform 0.2s;
            border-left: 4px solid transparent;
        }
        .spot-item:hover {
            background-color: #4a4a4a;
            transform: translateX(5px);
            border-left: 4px solid var(--accent-color);
        }
        .spot-item h5 {
            color: var(--text-primary);
            margin-bottom: 0.25rem;
        }
        .spot-item p {
            color: var(--text-secondary);
            font-size: 0.9rem;
            margin-bottom: 0;
        }
        .map-container {
            flex-grow: 1;
        }
        #map {
            width: 100%;
            height: 100%;
        }
        .leaflet-container {
             /* Dark mode for map tiles */
            filter: invert(100%) hue-rotate(180deg) brightness(95%) contrast(90%);
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">Lost@SRM</a>
        </div>
    </nav>

    <div class="main-content">
        <div class="sidebar" id="sidebar">
            <h2 id="sidebar-title">Locations</h2>
            <div id="spots-list">
                <!-- Spot items will be dynamically loaded here -->
            </div>
        </div>
        <div class="map-container">
            <div id="map"></div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
    <script>
        $(document).ready(function() {
            // Static spot definitions
            const staticSpots = {
                "Academic Blocks": [
                    { name: "Shiva Temple", lat: 12.823200041081364, lng: 80.0430273532602, desc: "Main temple in the middle of the Campus", imagePath: "https://placehold.co/120x90/333/FFF?text=Temple" },
                    { name: "UB Building", lat: 12.823671161264024, lng: 80.04246168953195, desc: "University Building." },
                    { name: "Hotel Management Building", lat: 12.822982544581228, lng: 80.04129462261723, desc: "Houses the School of Hotel Management." },
                    { name: "BEL Block", lat: 12.823575741233158, lng: 80.04352584731893, desc: "Basic Engineering Labs." },
                    { name: "Boys Hostel Gate 5", lat: 12.822870653335514, lng: 80.04330453574768, desc: "Entrance to the boys' residential area." },
                    { name: "Clock Tower", lat: 12.822978738198902, lng: 80.04478707107354, desc: "A central campus landmark." },
                    { name: "Vendhar Square", lat: 12.82334955363787, lng: 80.04527815443902, desc: "A popular student gathering area." },
                    { name: "Tech Park 1 Building", lat: 12.824897299097508, lng: 80.04508800432032, desc: "Main building of the Tech Park.", imagePath: "https://placehold.co/120x90/333/FFF?text=Tech+Park" },
                    { name: "Tech Park 2 Building", lat: 12.824844095506318, lng: 80.04587175344176, desc: "Expansion of the Tech Park." },
                    { name: "TP Ganesh Auditorium", lat: 12.824792662448662, lng: 80.0466364553521, desc: "Large auditorium in Tech Park." },
                    { name: "Dental College", lat: 12.825274718923515, lng: 80.04754586899175, desc: "SRM Dental College and Hospital." },
                    { name: "Biotech Block", lat: 12.824705848077725, lng: 80.04404308237294, desc: "Department of Biotechnology." },
                    { name: "BBA Block", lat: 12.825268516099912, lng: 80.04470116707829, desc: "Department of Business Administration." },
                    { name: "Girls Hostel (M Block)", lat: 12.82075522042646, lng: 80.04603984621704, desc: "A major residential block for female students." },
                    { name: "School of Architecture", lat: 12.824114021506794, lng: 80.04382878325396, desc: "Houses the architecture department." },
                    { name: "Main Campus Gate", lat: 12.820912034597434, lng: 80.0385296976021, desc: "Main entrance to the university." }
                ],
                "Food/Chill Spots": [
                    { name: "Java Foodcourt", lat: 12.823324149658905, lng: 80.04450303834683, desc: "Main food court with various options.", imagePath: "https://placehold.co/120x90/333/FFF?text=Java" },
                    { name: "UB Canteen (Ground Floor)", lat: 12.82343822498142, lng: 80.04229037158717, desc: "Canteen located in the University Building." },
                    { name: "GenZ Cafe", lat: 12.822807802116003, lng: 80.04245040003421, desc: "A modern cafe popular with students.", imagePath: "https://placehold.co/120x90/333/FFF?text=GenZ" },
                    { name: "Tech Park Canteen", lat: 12.8247809653894, lng: 80.04478303619898, desc: "Canteen serving the Tech Park area." },
                    { name: "Slice of Life", lat: 12.821772409314374, lng: 80.0478134291603, desc: "Bakery and cafe near the hospital." },
                    { name: "Slice of Life (Vendhar Square)", lat: 12.823606195639735, lng: 80.04560392132555, desc: "Another outlet at a popular spot." }
                ]
            };

            const urlParams = new URLSearchParams(window.location.search);
            const category = urlParams.get('category');
            const source = urlParams.get('source');

            $('#sidebar-title').text(category || 'All Spots');
            
            // --- MAP BOUNDARY SETUP ---
            // South-West corner (bottom-left)
            const southWest = L.latLng(12.820121415555906, 80.03715285029237); 
            // North-East corner (top-right)
            const northEast = L.latLng(12.826401622469241, 80.05111818739935); 
            const bounds = L.latLngBounds(southWest, northEast);

            // Initialize map with a default view and boundaries
            const map = L.map('map', {
                center: [12.823040816932304, 80.0445011273556],
                zoom: 16,
                maxBounds: bounds, // Restricts map view to the defined boundary
                minZoom: 15        // Prevents zooming out too far
            });

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);
            
            const markers = {};

            // Function to populate the sidebar and map
            function populateData(spots) {
                const spotsList = $('#spots-list');
                spotsList.empty(); // Clear previous items

                if (!spots || spots.length === 0) {
                    spotsList.html('<p class="text-secondary">No spots found in this category.</p>');
                    return;
                }

                spots.forEach(spot => {
                    const lat = source === 'db' ? spot.latitude : spot.lat;
                    const lng = source === 'db' ? spot.longitude : spot.lng;
                    const desc = source === 'db' ? spot.description : spot.desc;
                    const imagePath = spot.imagePath; // Works for both static and db spots
                    
                    // Add item to sidebar
                    const spotItem = $('<div class="spot-item" data-lat="' + lat + '" data-lng="' + lng + '">' +
                                       '<h5>' + spot.name + '</h5>' +
                                       '<p>' + (desc || '') + '</p>' +
                                       '</div>');
                    spotsList.append(spotItem);

                    // Add marker to map
                    let imageHtml = '';
                    if (imagePath) {
                        imageHtml = '<img src="' + imagePath + '" alt="' + spot.name + '" style="width:120px; height:auto; border-radius: 4px; margin-bottom: 5px;"/>';
                    }
                    const popupContent = '<div class="text-center">' + imageHtml + '<b>' + spot.name + '</b></div>';
                    
                    markers[spot.name] = L.marker([lat, lng]).addTo(map).bindPopup(popupContent);
                });
            }

            // Decide which data source to use
            if (source === 'db') {
                // Fetch spots from the database
                $.getJSON('getSpots', function(dbSpots) {
                    const filteredSpots = dbSpots.filter(spot => spot.category === category);
                    populateData(filteredSpots);
                });
            } else {
                // Use the static, pre-defined spots
                const spotsForCategory = staticSpots[category] || [];
                populateData(spotsForCategory);
            }

            // Handle clicks on sidebar items
            $('#spots-list').on('click', '.spot-item', function() {
                const lat = $(this).data('lat');
                const lng = $(this).data('lng');
                const name = $(this).find('h5').text();
                
                map.flyTo([lat, lng], 18);
                
                // Open the corresponding marker's popup
                if (markers[name]) {
                    markers[name].openPopup();
                }
            });
        });
    </script>
</body>
</html>

