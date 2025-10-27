<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Map View - Lost@SRM</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.7.1/dist/leaflet.css" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Exo+2:wght@300;400;600;700&family=Space+Grotesk:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --dark-bg: #0a0a0a;
            --container-bg: linear-gradient(135deg, #1a1a2e 0%, #2d1b69 50%, #0f0c29 100%);
            --container-bg-solid: #1a1a2e;
            --text-primary: #ffffff;
            --text-secondary: #b8c5d6;
            --accent-color: #00d4ff;
            --accent-hover: #0099cc;
            --accent-glow: rgba(0, 212, 255, 0.4);
            --purple-accent: #8b5cf6;
            --purple-glow: rgba(139, 92, 246, 0.5);
            --blue-accent: #4a90e2;
            --blue-glow: rgba(74, 144, 226, 0.5);
            --dark-blue: #1a1a2e;
            --midnight-purple: #2d1b69;
            --deep-purple: #0f0c29;
            --neon-blue: #00bfff;
            --neon-glow: rgba(0, 191, 255, 0.6);
            --violet-accent: #6a0dad;
            --violet-glow: rgba(106, 13, 173, 0.4);
        }
        
        * {
            box-sizing: border-box;
        }
        
        body {
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 50%, #16213e 100%);
            color: var(--text-primary);
            font-family: 'Exo 2', sans-serif;
            display: flex;
            flex-direction: column;
            height: 100vh;
            margin: 0;
            overflow: hidden;
        }
        
        .navbar {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.6), 0 0 40px var(--accent-glow);
            flex-shrink: 0;
            border-bottom: 2px solid var(--accent-color);
        }
        
        .navbar-brand {
            color: var(--accent-color) !important;
            font-family: 'Orbitron', monospace;
            font-weight: 900;
            font-size: 1.5rem;
            text-shadow: 0 0 20px var(--accent-glow);
            letter-spacing: 2px;
        }
        
        .main-content {
            display: flex;
            flex-grow: 1;
            overflow: hidden;
            position: relative;
        }
        
        .main-content::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 20% 50%, var(--purple-glow) 0%, transparent 50%),
                        radial-gradient(circle at 80% 20%, var(--accent-glow) 0%, transparent 50%),
                        radial-gradient(circle at 40% 80%, var(--green-glow) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
        }
        
        .sidebar {
            width: 380px;
            background: var(--container-bg);
            padding: 2rem;
            overflow-y: auto;
            flex-shrink: 0;
            border-right: 2px solid var(--accent-color);
            position: relative;
            z-index: 1;
            backdrop-filter: blur(10px);
        }
        
        .sidebar h2 {
            color: var(--text-primary);
            font-family: 'Orbitron', monospace;
            font-weight: 700;
            margin-bottom: 2rem;
            text-align: center;
            text-shadow: 0 0 15px var(--accent-glow);
            letter-spacing: 1px;
            position: relative;
        }
        
        .sidebar h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, var(--accent-color), var(--purple-accent));
            border-radius: 2px;
        }
        
        .spot-item {
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.1) 0%, rgba(255, 255, 255, 0.05) 100%);
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            position: relative;
            overflow: hidden;
        }
        
        .spot-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.5s;
        }
        
        .spot-item:hover {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.2) 0%, rgba(139, 92, 246, 0.1) 100%);
            transform: translateX(10px) translateY(-2px);
            border-left: 4px solid var(--accent-color);
            box-shadow: 0 10px 30px rgba(0, 212, 255, 0.3), 0 0 20px var(--accent-glow);
        }
        
        .spot-item:hover::before {
            left: 100%;
        }
        
        .user-location-marker {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% {
                transform: scale(1);
                opacity: 1;
            }
            50% {
                transform: scale(1.2);
                opacity: 0.7;
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        
        .location-controls .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
        }
        
        .leaflet-control-zoom {
            background: rgba(26, 26, 46, 0.9) !important;
            border: 1px solid #555 !important;
        }
        
        .leaflet-control-zoom a {
            background-color: rgba(26, 26, 46, 0.9) !important;
            color: var(--text-primary) !important;
            border: 1px solid #555 !important;
        }
        
        .leaflet-control-zoom a:hover {
            background-color: rgba(0, 212, 255, 0.2) !important;
        }
        
        .spot-item h5 {
            color: var(--text-primary);
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 600;
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
        }
        
        .spot-item p {
            color: var(--text-secondary);
            font-size: 0.95rem;
            margin-bottom: 0;
            line-height: 1.4;
        }
        
        .map-container {
            flex-grow: 1;
            position: relative;
            z-index: 1;
        }
        
        #map {
            width: 100%;
            height: 100%;
            border-radius: 0;
        }
        
        .leaflet-container {
            border-radius: 0;
        }
        
        /* Ensure images maintain original colors */
        img {
            filter: none !important;
            -webkit-filter: none !important;
        }
        
        /* Specific styling for popup images */
        .leaflet-popup-content img {
            filter: none !important;
            -webkit-filter: none !important;
            max-width: 200px;
            height: auto;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
        }
        
        /* Image Upload Modal Styles */
        .image-upload-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            backdrop-filter: blur(10px);
            z-index: 1000;
            display: none;
            align-items: center;
            justify-content: center;
        }
        
        .modal-content {
            background: var(--container-bg);
            border-radius: 20px;
            padding: 2rem;
            max-width: 500px;
            width: 90%;
            border: 2px solid var(--accent-color);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5), 0 0 40px var(--accent-glow);
        }
        
        .modal-header {
            text-align: center;
            margin-bottom: 2rem;
        }
        
        .modal-header h3 {
            color: var(--text-primary);
            font-family: 'Orbitron', monospace;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        
        .btn-upload {
            background: linear-gradient(135deg, var(--accent-color), var(--purple-accent));
            border: none;
            color: white;
            padding: 0.75rem 2rem;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .btn-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(0, 212, 255, 0.4);
        }
        
        .btn-close {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            border: none;
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 20px;
            cursor: pointer;
            margin-left: 1rem;
        }
        
        /* Custom scrollbar */
        .sidebar::-webkit-scrollbar {
            width: 8px;
        }
        
        .sidebar::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 4px;
        }
        
        .sidebar::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, var(--accent-color), var(--purple-accent));
            border-radius: 4px;
        }
        
        .sidebar::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, var(--purple-accent), var(--green-accent));
        }
        
        /* File input styling */
        .form-control-file {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.1) 0%, rgba(0, 0, 0, 0.6) 100%);
            color: var(--text-primary);
            border: 2px solid rgba(0, 212, 255, 0.3);
            border-radius: 8px;
            padding: 0.5rem;
            font-family: 'Space Grotesk', sans-serif;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            width: 100%;
        }
        
        .form-control-file:focus {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.2) 0%, rgba(0, 0, 0, 0.8) 100%);
            border-color: var(--accent-color);
            box-shadow: 0 0 10px var(--accent-glow);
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
            <div class="location-controls" style="margin-bottom: 1rem; padding: 1rem; background-color: #383838; border-radius: 8px; border: 1px solid #555;">
                <h4 style="color: var(--text-primary); margin-bottom: 0.8rem; font-size: 1rem;">GPS Location</h4>
                <button type="button" class="btn btn-primary btn-sm" onclick="getCurrentLocation()" style="background: linear-gradient(135deg, #00d4ff, #8b5cf6); border: none; color: white; font-weight: 600; padding: 0.5rem 1rem; border-radius: 15px; transition: all 0.3s ease; margin-right: 0.5rem; font-size: 0.8rem;">Find Me</button>
                <button type="button" class="btn btn-secondary btn-sm" onclick="stopLocationTracking()" style="background: linear-gradient(135deg, #6c757d, #495057); border: none; color: white; font-weight: 600; padding: 0.5rem 1rem; border-radius: 15px; transition: all 0.3s ease; font-size: 0.8rem;">Stop</button>
                <p style="color: var(--text-secondary); font-size: 0.7rem; margin-top: 0.5rem; margin-bottom: 0;">Enable location services for real-time tracking</p>
            </div>
            <div id="spots-list">
            </div>
        </div>
        <div class="map-container">
            <div id="map"></div>
        </div>
    </div>

    <div class="image-upload-modal" id="imageUploadModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="modalTitle">Upload Image for Spot</h3>
                <p style="color: var(--text-secondary); margin: 0;">Add a photo to enhance this location</p>
            </div>
            <div class="form-group">
                <label for="imageInput" style="color: var(--text-primary); font-size: 1rem; margin-bottom: 0.5rem; display: block;">Choose Files</label>
                <input type="file" class="form-control-file" id="imageInput" name="image" accept="image/*" required>
            </div>
            <div style="text-align: center; margin-top: 1.5rem;">
                <button class="btn-upload" id="uploadBtn" disabled>Upload Image</button>
                <button class="btn-close" id="closeModal">Cancel</button>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
    <script>
        let currentSpot = null;
        
        window.openImageUpload = function(spotName) {
            console.log('openImageUpload called with:', spotName);
            currentSpot = spotName;
            console.log('currentSpot set to:', currentSpot);
            $('#modalTitle').text('Upload Image for ' + spotName);
            $('#imageUploadModal').css('display', 'flex');
            $('#uploadBtn').prop('disabled', true);
            $('#imageInput').val('');
        };

        window.removeImage = function(spotName) {
            if (confirm('Are you sure you want to remove the image for ' + spotName + '?')) {
                console.log('Removing image for spot:', spotName);
                console.log('Making AJAX request to: removeImage');
                
                $.ajax({
                    url: 'removeImage',
                    type: 'POST',
                    data: { spotName: spotName },
                    dataType: 'json',
                    beforeSend: function(xhr) {
                        console.log('AJAX request starting...');
                        console.log('Request URL:', xhr.url || 'removeImage');
                        console.log('Request method:', 'POST');
                        console.log('Request data:', { spotName: spotName });
                    },
                    success: function(response) {
                        console.log('Remove image response:', response);
                        console.log('Response type:', typeof response);
                        if (response.success) {
                            alert('Image removed successfully for ' + spotName + '!');
                            
                           if (window.markers[spotName]) {
                               const spotData = window.markers[spotName].spotData;
                               const popupContent = '<div class="text-center" style="font-family: \'Space Grotesk\', sans-serif; min-width: 200px;">' +
                                                   '<b style="color: #00d4ff;">' + spotName + '</b>' +
                                                   '<br><small style="color: #b8c5d6;">' + (spotData.desc || spotData.description || '') + '</small>' +
                                                   '<div style="margin-top: 0.5rem;">' +
                                                   '<button onclick="openImageUpload(\'' + spotName + '\')" style="background: linear-gradient(135deg, #00d4ff, #8b5cf6); border: none; color: white; padding: 0.3rem 0.8rem; border-radius: 15px; cursor: pointer; font-size: 0.7rem; width: 100%;">Upload Image</button>' +
                                                   '</div>' +
                                                   '</div>';
                               window.markers[spotName].setPopupContent(popupContent);
                           }
                        } else {
                            alert('Failed to remove image: ' + response.message);
                        }
                    },
                    error: function(xhr, status, error) {
                        console.log('Remove image error details:');
                        console.log('XHR:', xhr);
                        console.log('Status:', status);
                        console.log('Error:', error);
                        console.log('Response text:', xhr.responseText);
                        console.log('Response status:', xhr.status);
                        console.log('Response statusText:', xhr.statusText);
                        alert('Failed to remove image: ' + error + ' (Status: ' + xhr.status + ')');
                    }
                });
            }
        };
        
        window.getCurrentLocation = function() {
            console.log('getCurrentLocation function called');
            if (navigator.geolocation) {
                console.log('Geolocation is supported');
                navigator.geolocation.getCurrentPosition(
                    function(position) {
                        const userLat = position.coords.latitude;
                        const userLng = position.coords.longitude;
                        
                        console.log('User location:', userLat, userLng);
                        
                        if (window.map && window.bounds && window.bounds.contains([userLat, userLng])) {
                            window.map.setView([userLat, userLng], 18);
                            
                            if (window.userLocationMarker) {
                                window.map.removeLayer(window.userLocationMarker);
                            }
                            
                            window.userLocationMarker = L.marker([userLat, userLng], {
                                icon: L.divIcon({
                                    className: 'user-location-marker',
                                    html: '<div style="background: #00d4ff; border: 3px solid white; border-radius: 50%; width: 20px; height: 20px; box-shadow: 0 0 10px rgba(0, 212, 255, 0.8);"></div>',
                                    iconSize: [20, 20],
                                    iconAnchor: [10, 10]
                                })
                            }).addTo(window.map);
                            
                            window.userLocationMarker.bindPopup('<b>Your Location</b><br>You are here!').openPopup();
                            
                            if (window.startLocationTracking) {
                                window.startLocationTracking();
                            }
                        } else {
                            console.log('User location is outside campus bounds or map not ready');
                            alert('You are outside the campus area or map is not ready. Map will show campus view.');
                        }
                    },
                    function(error) {
                        console.log('Geolocation error:', error);
                        switch(error.code) {
                            case error.PERMISSION_DENIED:
                                alert('Location access denied. Please enable location services.');
                                break;
                            case error.POSITION_UNAVAILABLE:
                                alert('Location information unavailable.');
                                break;
                            case error.TIMEOUT:
                                alert('Location request timed out.');
                                break;
                        }
                    },
                    {
                        enableHighAccuracy: true,
                        timeout: 10000,
                        maximumAge: 300000
                    }
                );
            } else {
                console.log('Geolocation is not supported');
                alert('Geolocation is not supported by this browser.');
            }
        };
        
        window.stopLocationTracking = function() {
            if (window.watchId) {
                navigator.geolocation.clearWatch(window.watchId);
                window.watchId = null;
            }
            if (window.userLocationMarker && window.map) {
                window.map.removeLayer(window.userLocationMarker);
                window.userLocationMarker = null;
            }
        };
        
        function removeReportById(reportId, reportName) {
            if (confirm('Are you sure you want to remove this report?\n\n' + reportName)) {
                console.log('Removing report with ID:', reportId);
            
            $.ajax({
                    url: 'removeSpot',
                type: 'POST',
                    data: { spotId: reportId },
                dataType: 'json',
                success: function(response) {
                        console.log('Remove report response:', response);
                    if (response.success) {
                            alert('Report removed successfully!');
                            loadMapData();
                    } else {
                            alert('Failed to remove report: ' + response.message);
                    }
                },
                error: function(xhr, status, error) {
                        console.log('Remove report error:', xhr.responseText);
                        alert('Failed to remove report: ' + error);
                    }
                });
            }
        }


        $(document).ready(function() {
            const staticSpots = {
                "Academic Blocks": [
                    { name: "BBA Block", lat: 12.825268516099912, lng: 80.04470116707829, desc: "Department of Business Administration", imagePath: "uploads/BBA_Block.jpg" },
                    { name: "BEL Block", lat: 12.823575741233158, lng: 80.04352584731893, desc: "Basic Engineering Labs", imagePath: "uploads/BEL_Block.jpg" },
                    { name: "Biotech Block", lat: 12.824705848077725, lng: 80.04404308237294, desc: "Department of Biotechnology", imagePath: "uploads/Biotech_Block.jpg" },
                    { name: "Boys Hostel Gate 5", lat: 12.822870653335514, lng: 80.04330453574768, desc: "Entrance to the boys' residential area", imagePath: "uploads/Boys_Hostel_Gate_5.jpg" },
                    { name: "Clock Tower", lat: 12.822978738198902, lng: 80.04478707107354, desc: "A central campus landmark" },
                    { name: "Dental College", lat: 12.825274718923515, lng: 80.04754586899175, desc: "SRM Dental College and Hospital", imagePath: "uploads/Dental_College.jpg" },
                    { name: "Girls Hostel (M Block)", lat: 12.82075522042646, lng: 80.04603984621704, desc: "A major residential block for female students", imagePath: "uploads/Girls_Hostel_M_Block.jpg" },
                    { name: "Global Hospital", lat: 12.825500000000000, lng: 80.048000000000000, desc: "SRM Global Hospital and Medical Center", imagePath: "uploads/Global_Hospital.jpg" },
                    { name: "Hotel Management Building", lat: 12.822982544581228, lng: 80.04129462261723, desc: "Houses the School of Hotel Management", imagePath: "uploads/Hotel_Management_Building.avif" },
                    { name: "Main Campus Gate", lat: 12.820912034597434, lng: 80.0385296976021, desc: "Main entrance to the university" },
                    { name: "School of Architecture", lat: 12.824114021506794, lng: 80.04382878325396, desc: "Houses the architecture department" },
                    { name: "Shiva Temple", lat: 12.823200041081364, lng: 80.0430273532602, desc: "Main temple in the middle of the Campus" },
                    { name: "Sir CV Raman Research Park", lat: 12.825124138561792, lng: 80.04436792607551, desc: "Research facility dedicated to Sir CV Raman" },
                    { name: "SRM Chemical Block", lat: 12.824091552443365, lng: 80.04324585965362, desc: "Department of Chemical Engineering" },
                    { name: "SRM Fablab", lat: 12.822446760456128, lng: 80.04573806778762, desc: "Fabrication laboratory for hands-on learning", imagePath: "uploads/SRM_Fablab.jpg" },
                    { name: "Tech Park 1 Building", lat: 12.824897299097508, lng: 80.04508800432032, desc: "Main building of the Tech Park", imagePath: "uploads/Tech_Park_1_Building_1761493717040.jpg" },
                    { name: "Tech Park 2 Building", lat: 12.824844095506318, lng: 80.04587175344176, desc: "Expansion of the Tech Park", imagePath: "uploads/Tech_Park_2_Building.jpg" },
                    { name: "TP Ganesan Mini Hall 1", lat: 12.824692127554421, lng: 80.0467771675454, desc: "Smaller conference hall in Tech Park" },
                    { name: "TP Ganesan Mini Hall 2", lat: 12.824688237225352, lng: 80.04689187604565, desc: "Second smaller conference hall in Tech Park" },
                    { name: "TP Ganesh Auditorium", lat: 12.824792662448662, lng: 80.0466364553521, desc: "Large auditorium in Tech Park", imagePath: "uploads/TP_Ganesh_Auditorium.jpg" },
                    { name: "UB Building", lat: 12.823671161264024, lng: 80.04246168953195, desc: "University Building", imagePath: "uploads/UB_Building.jpg" },
                    { name: "Vendhar Square", lat: 12.82334955363787, lng: 80.04527815443902, desc: "A popular student gathering area", imagePath: "uploads/Vendhar_Square.jpg" }
                ],
                "Food/Chill Spots": [
                    { name: "Java Foodcourt", lat: 12.823324149658905, lng: 80.04450303834683, desc: "Main food court with various options" },
                    { name: "UB Canteen (Ground Floor)", lat: 12.82343822498142, lng: 80.04229037158717, desc: "Canteen located in the University Building" },
                    { name: "GenZ Cafe", lat: 12.822807802116003, lng: 80.04245040003421, desc: "A modern cafe popular with students", imagePath: "uploads/GenZ_Cafe.avif" },
                    { name: "Tech Park Canteen", lat: 12.8247809653894, lng: 80.04478303619898, desc: "Canteen serving the Tech Park area" },
                    { name: "Slice of Life", lat: 12.821772409314374, lng: 80.0478134291603, desc: "Bakery and cafe near the hospital", imagePath: "uploads/Slice_of_Life.jpg" },
                    { name: "Slice of Life (Vendhar Square)", lat: 12.823606195639735, lng: 80.04560392132555, desc: "Another outlet at a popular spot", imagePath: "uploads/Slice_of_Life.jpg" }
                ]
            };

            const urlParams = new URLSearchParams(window.location.search);
            const category = urlParams.get('category');
            const source = urlParams.get('source');

            $('#sidebar-title').text(category || 'All Spots');
            
            window.southWest = L.latLng(12.820121415555906, 80.03715285029237); 
            window.northEast = L.latLng(12.826401622469241, 80.05111818739935); 
            window.bounds = L.latLngBounds(window.southWest, window.northEast);

            window.map = L.map('map', {
                center: [12.823040816932304, 80.0445011273556],
                zoom: 16,
                maxBounds: window.bounds,
                minZoom: 15
            });

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(window.map);
            
            window.map.doubleClickZoom.enable();
            window.map.scrollWheelZoom.enable();
            window.map.boxZoom.enable();
            window.map.keyboard.enable();
            window.map.dragging.enable();
            window.map.touchZoom.enable();
            
            window.markers = {};
            window.userLocationMarker = null;
            window.watchId = null;

            const locationControl = L.Control.extend({
                options: {
                    position: 'topright'
                },
                onAdd: function(map) {
                    const container = L.DomUtil.create('div', 'leaflet-bar leaflet-control leaflet-control-custom');
                    container.style.backgroundColor = 'rgba(26, 26, 46, 0.9)';
                    container.style.border = '1px solid #555';
                    container.style.borderRadius = '4px';
                    
                    const button = L.DomUtil.create('a', 'leaflet-control-locate', container);
                    button.innerHTML = 'GPS';
                    button.style.color = '#00d4ff';
                    button.style.fontSize = '18px';
                    button.style.padding = '8px';
                    button.style.textDecoration = 'none';
                    button.style.display = 'block';
                    button.title = 'Find My Location';
                    
                    button.onclick = function(e) {
                        L.DomEvent.stopPropagation(e);
                        window.getCurrentLocation();
                    };
                    
                    L.DomEvent.disableClickPropagation(container);
                    return container;
                }
            });
            
            window.map.addControl(new locationControl());


            window.startLocationTracking = function() {
                if (window.watchId) {
                    navigator.geolocation.clearWatch(window.watchId);
                }
                
                window.watchId = navigator.geolocation.watchPosition(
                    function(position) {
                        const userLat = position.coords.latitude;
                        const userLng = position.coords.longitude;
                        
                        console.log('Location updated:', userLat, userLng);
                        
                        if (window.bounds.contains([userLat, userLng])) {
                            if (window.userLocationMarker) {
                                window.userLocationMarker.setLatLng([userLat, userLng]);
                            }
                            
                            const distance = window.map.distance(window.map.getCenter(), [userLat, userLng]);
                            if (distance > 50) {
                                window.map.panTo([userLat, userLng]);
                            }
                        }
                    },
                    function(error) {
                        console.log('Location tracking error:', error);
                    },
                    {
                        enableHighAccuracy: true,
                        timeout: 15000,
                        maximumAge: 10000
                    }
                );
            };

            window.stopLocationTracking = function() {
                if (window.watchId) {
                    navigator.geolocation.clearWatch(window.watchId);
                    window.watchId = null;
                }
                if (window.userLocationMarker && window.map) {
                    window.map.removeLayer(window.userLocationMarker);
                    window.userLocationMarker = null;
                }
            };

            function populateData(spots) {
                const spotsList = $('#spots-list');
                spotsList.empty();

                if (!spots || spots.length === 0) {
                    spotsList.append('<p class="text-secondary">No spots found in this category.</p>');
                    return;
                }

                spots.forEach(spot => {
                    const lat = source === 'db' ? spot.latitude : spot.lat;
                    const lng = source === 'db' ? spot.longitude : spot.lng;
                    const desc = source === 'db' ? spot.description : spot.desc;
                    const imagePath = spot.imagePath;
                    
                    let spotItemHtml = '<div class="spot-item" data-lat="' + lat + '" data-lng="' + lng + '" data-spot-name="' + spot.name + '" data-spot-id="' + spot.id + '">' +
                                       '<h5>' + spot.name + '</h5>' +
                                      '<p>' + (desc || '') + '</p>';
                    
                    if ((category === 'Lost and Found' || category === 'User Submitted Spots') && source === 'db' && spot.id) {
                        const buttonText = category === 'Lost and Found' ? 'Remove Report' : 'Remove Spot';
                        spotItemHtml += '<button type="button" class="btn btn-danger btn-sm" onclick="removeReportById(' + spot.id + ', \'' + spot.name + '\')" style="background: linear-gradient(135deg, #ff6b6b, #ee5a24); border: none; color: white; font-weight: 600; padding: 0.4rem 0.8rem; border-radius: 15px; transition: all 0.3s ease; margin-top: 0.5rem; font-size: 0.8rem;">' + buttonText + '</button>';
                    }
                    
                    spotItemHtml += '</div>';
                    
                    const spotItem = $(spotItemHtml);
                    spotsList.append(spotItem);

                    let imageHtml = '';
                    if (imagePath) {
                        imageHtml = '<img src="' + imagePath + '" alt="' + spot.name + '" style="width:120px; height:auto; border-radius: 4px; margin-bottom: 5px;"/>';
                    }
                    let buttonsHtml = '<button onclick="openImageUpload(\'' + spot.name + '\')" style="background: linear-gradient(135deg, #00d4ff, #8b5cf6); border: none; color: white; padding: 0.3rem 0.8rem; border-radius: 15px; cursor: pointer; font-size: 0.7rem; width: 100%; margin-bottom: 0.3rem;">Upload Image</button>';
                    
                    if (imagePath) {
                        buttonsHtml += '<button onclick="removeImage(\'' + spot.name + '\')" style="background: linear-gradient(135deg, #ff6b6b, #ee5a24); border: none; color: white; padding: 0.3rem 0.8rem; border-radius: 15px; cursor: pointer; font-size: 0.7rem; width: 100%;">Remove Image</button>';
                    }
                    
                    const popupContent = '<div class="text-center" style="font-family: \'Space Grotesk\', sans-serif; min-width: 200px;">' + 
                                        imageHtml + 
                                        '<b style="color: #00d4ff;">' + spot.name + '</b>' +
                                        '<br><small style="color: #b8c5d6;">' + (desc || '') + '</small>' +
                                        '<div style="margin-top: 0.5rem;">' +
                                        buttonsHtml +
                                        '</div>' +
                                        '</div>';
                    
                    window.markers[spot.name] = L.marker([lat, lng]).addTo(window.map).bindPopup(popupContent);
                    
                    window.markers[spot.name].spotData = spot;
                });
            }


            $('#closeModal').click(function() {
                $('#imageUploadModal').hide();
                currentSpot = null;
            });

            $('#imageUploadModal').click(function(e) {
                if (e.target === this) {
                    $('#imageUploadModal').hide();
                    currentSpot = null;
                }
            });

            $('#imageInput').change(function() {
                const file = this.files[0];
                if (file) {
                    $('#uploadBtn').prop('disabled', false);
                } else {
                    $('#uploadBtn').prop('disabled', true);
                }
            });

            $('#uploadBtn').click(function() {
                const file = $('#imageInput')[0].files[0];
                console.log('Upload button clicked');
                console.log('File:', file);
                console.log('Current spot:', currentSpot);
                
                if (!file) {
                    alert('Please select a file first');
                    return;
                }
                
                if (!currentSpot) {
                    alert('No spot selected');
                    return;
                }
                
                    console.log('Starting upload for spot:', currentSpot);
                    console.log('File:', file.name, 'Size:', file.size);
                    $(this).prop('disabled', true).text('Uploading...');
                    
                    const formData = new FormData();
                    formData.append('image', file);
                    formData.append('spotName', currentSpot);
                    
                    console.log('FormData created, sending to uploadImage');
                console.log('FormData entries:');
                for (let [key, value] of formData.entries()) {
                    console.log(key, value);
                }
                    
                    $.ajax({
                        url: 'uploadImage',
                        type: 'POST',
                        data: formData,
                        processData: false,
                        contentType: false,
                    dataType: 'json',
                        success: function(response) {
                            console.log('Upload success response:', response);
                        console.log('Response type:', typeof response);
                        
                        if (response && typeof response === 'object') {
                            console.log('Parsed result:', response);
                            if (response.success) {
                                    alert('Image uploaded successfully for ' + currentSpot + '!');
                                
                                if (window.markers[currentSpot]) {
                                    const spotData = window.markers[currentSpot].spotData;
                                    const imageHtml = '<img src="' + response.imagePath + '" alt="' + currentSpot + '" style="width:120px; height:auto; border-radius: 4px; margin-bottom: 5px;"/>';
                                    const popupContent = '<div class="text-center" style="font-family: \'Space Grotesk\', sans-serif; min-width: 200px;">' + 
                                                        imageHtml + 
                                                        '<b style="color: #00d4ff;">' + currentSpot + '</b>' +
                                                        '<br><small style="color: #b8c5d6;">' + (spotData.desc || spotData.description || '') + '</small>' +
                                                        '<div style="margin-top: 0.5rem;">' +
                                                        '<button onclick="openImageUpload(\'' + currentSpot + '\')" style="background: linear-gradient(135deg, #00d4ff, #8b5cf6); border: none; color: white; padding: 0.3rem 0.8rem; border-radius: 15px; cursor: pointer; font-size: 0.7rem; width: 100%; margin-bottom: 0.3rem;">Upload Image</button>' +
                                                        '<button onclick="removeImage(\'' + currentSpot + '\')" style="background: linear-gradient(135deg, #ff6b6b, #ee5a24); border: none; color: white; padding: 0.3rem 0.8rem; border-radius: 15px; cursor: pointer; font-size: 0.7rem; width: 100%;">Remove Image</button>' +
                                                        '</div>' +
                                                        '</div>';
                                    window.markers[currentSpot].setPopupContent(popupContent);
                                }
                                } else {
                                alert('Upload failed: ' + response.message);
                            }
                        } else {
                            console.log('Unexpected response format:', response);
                            alert('Upload completed but unexpected response format');
                            }
                        },
                        error: function(xhr, status, error) {
                        console.log('Upload error details:');
                        console.log('XHR:', xhr);
                            console.log('Status:', status);
                            console.log('Error:', error);
                        console.log('Response Text:', xhr.responseText);
                        console.log('Response Status:', xhr.status);
                        console.log('Response Headers:', xhr.getAllResponseHeaders());
                        alert('Upload failed: ' + error + ' - Status: ' + xhr.status + ' - Response: ' + xhr.responseText);
                        },
                        complete: function() {
                            $('#imageUploadModal').hide();
                            currentSpot = null;
                            $('#uploadBtn').prop('disabled', false).text('Upload Image');
                        $('#imageInput').val('');
                        $('#uploadBtn').prop('disabled', true);
                    }
                });
            });

            if (source === 'db') {
                $.getJSON('getSpots', function(dbSpots) {
                    let filteredSpots;
                    if (category === 'User Submitted Spots') {
                        // Show all spots except Lost and Found
                        filteredSpots = dbSpots.filter(spot => spot.category !== 'Lost and Found');
                    } else {
                        // Show spots matching the specific category
                        filteredSpots = dbSpots.filter(spot => spot.category === category);
                    }
                    populateData(filteredSpots);
                });
            } else {
                const spotsForCategory = staticSpots[category] || [];
                populateData(spotsForCategory);
            }

            $('#spots-list').on('click', '.spot-item', function(e) {
                const lat = $(this).data('lat');
                const lng = $(this).data('lng');
                const name = $(this).find('h5').text();
                
                window.map.flyTo([lat, lng], 18);
                
                if (window.markers[name]) {
                    window.markers[name].openPopup();
                }
            });

            $('.spot-item').hover(
                function() {
                    $(this).css('transform', 'translateX(10px) translateY(-2px)');
                },
                function() {
                    $(this).css('transform', 'translateX(0) translateY(0)');
                }
            );
            
            setTimeout(function() {
                if (navigator.geolocation) {
                    navigator.geolocation.getCurrentPosition(
                        function(position) {
                            console.log('Location permission granted');
                        },
                        function(error) {
                            console.log('Location permission not granted:', error);
                        },
                        { timeout: 5000, maximumAge: 300000 }
                    );
                }
            }, 2000);
        });
    </script>
</body>
</html>

