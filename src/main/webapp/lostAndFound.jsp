<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Lost/Found Item - Lost@SRM</title>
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
            --blue-accent: #4a90e2;
            --blue-glow: rgba(74, 144, 226, 0.5);
            --dark-blue: #1a1a2e;
            --midnight-purple: #2d1b69;
            --deep-purple: #0f0c29;
            --neon-blue: #00bfff;
            --neon-glow: rgba(0, 191, 255, 0.6);
            --purple-accent: #8b5cf6;
            --purple-glow: rgba(139, 92, 246, 0.5);
            --violet-accent: #6a0dad;
            --violet-glow: rgba(106, 13, 173, 0.4);
        }

        body { 
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 20%, #2d1b69 50%, #0f0c29 80%, #0a0a0a 100%);
            color: var(--text-primary);
            font-family: 'Exo 2', sans-serif;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }
        
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 20%, var(--blue-glow) 0%, transparent 60%),
                radial-gradient(circle at 80% 80%, var(--accent-glow) 0%, transparent 60%),
                radial-gradient(circle at 40% 60%, var(--neon-glow) 0%, transparent 60%),
                radial-gradient(circle at 60% 40%, var(--purple-glow) 0%, transparent 60%),
                radial-gradient(circle at 10% 90%, var(--violet-glow) 0%, transparent 50%),
                radial-gradient(circle at 90% 10%, var(--blue-glow) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
            animation: backgroundShift 20s ease-in-out infinite;
        }
        
        @keyframes backgroundShift {
            0%, 100% { opacity: 0.8; }
            50% { opacity: 1; }
        }
        
        .navbar { 
            background: linear-gradient(135deg, #1a1a2e 0%, #2d1b69 100%);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.6), 0 0 40px var(--accent-glow), 0 0 60px var(--purple-glow);
            border-bottom: 2px solid var(--accent-color);
            position: relative;
            z-index: 1;
        }
        
        .navbar-brand { 
            color: var(--accent-color) !important; 
            font-family: 'Orbitron', monospace;
            font-weight: 900;
            font-size: 1.8rem;
            text-shadow: 0 0 20px var(--accent-glow);
            letter-spacing: 2px;
            transition: all 0.3s ease;
        }
        
        .navbar-brand:hover {
            text-shadow: 0 0 30px var(--neon-glow);
            transform: scale(1.05);
        }
        
        .form-container { 
            max-width: 600px; 
            margin: 3rem auto; 
            padding: 2.5rem; 
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.15) 0%, rgba(139, 92, 246, 0.1) 50%, rgba(0, 0, 0, 0.8) 100%);
            border-radius: 20px; 
            border: 2px solid var(--accent-color);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5), 0 0 40px var(--accent-glow);
            position: relative;
            z-index: 1;
            backdrop-filter: blur(15px);
        }
        
        .form-container h2 { 
            color: var(--text-primary);
            font-family: 'Orbitron', monospace;
            font-weight: 700;
            font-size: 2.5rem;
            text-align: center;
            margin-bottom: 2rem;
            text-shadow: 0 0 20px var(--accent-glow);
            position: relative;
        }
        
        .form-container h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, var(--accent-color), var(--neon-blue));
            border-radius: 2px;
        }
        
        .view-saved-section {
            text-align: center;
            padding: 1rem;
            margin-bottom: 2rem;
            background-color: #383838;
            border-radius: 8px;
            border: 1px solid #555;
        }
        .view-saved-section a {
            color: var(--accent-color);
            text-decoration: none;
            font-weight: bold;
        }
        .view-saved-section a:hover {
            color: var(--accent-hover);
        }

        .form-control {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.1) 0%, rgba(0, 0, 0, 0.6) 100%);
            color: var(--text-primary);
            border: 2px solid rgba(0, 212, 255, 0.3);
            border-radius: 15px;
            padding: 1rem;
            font-family: 'Space Grotesk', sans-serif;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }
        
        /* Specific styling for item category dropdown */
        #itemType {
            color: #000000 !important;
        }
        
        #itemType option {
            color: #000000;
            background-color: #ffffff;
        }
        
        .form-control:focus {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.2) 0%, rgba(0, 0, 0, 0.8) 100%);
            color: var(--text-primary);
            border-color: var(--accent-color);
            box-shadow: 0 0 20px var(--accent-glow), 0 0 40px rgba(0, 212, 255, 0.3);
            transform: translateY(-2px);
        }
        
        .form-control::placeholder {
            color: var(--text-secondary);
            font-style: italic;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent-color), var(--neon-blue));
            border: none;
            color: white;
            font-weight: 700;
            padding: 1rem 2rem;
            border-radius: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(0, 212, 255, 0.3);
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0, 212, 255, 0.5);
        }
        
        .btn-primary:disabled {
            background: linear-gradient(135deg, #555, #666);
            border: none;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, var(--purple-accent), var(--blue-accent));
            border: none;
            color: white;
            font-weight: 600;
            padding: 0.8rem 1.5rem;
            border-radius: 20px;
            transition: all 0.3s ease;
        }
        
        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(139, 92, 246, 0.4);
        }
        
        #gps-status { font-weight: 500; }
        
        /* Ensure images maintain original colors */
        img {
            filter: none !important;
            -webkit-filter: none !important;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Lost@SRM</a>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            
            <div class="view-saved-section">
                <a href="mapView.jsp?category=Lost and Found&source=db">View Your Reports on the Map</a>
            </div>

            <h2 class="text-center mb-4">Report a Lost or Found Item</h2>
            
            <% if ("nogps".equals(request.getParameter("status"))) { %>
                <div class="alert alert-warning">Please pinpoint the location before submitting your report.</div>
            <% } %>

            <form action="addSpot" method="post" enctype="multipart/form-data">
                <input type="hidden" name="category" value="Lost and Found">

                <div class="form-group">
                    <label for="name">Item Name / Title</label>
                    <input type="text" class="form-control" id="name" name="name" placeholder="e.g., 'Found an iPhone 13' or 'Lost Black Wallet'" required>
                </div>
                
                <div class="form-group">
                    <label for="itemType">Category of Item</label>
                    <select class="form-control" id="itemType" name="itemType" required onchange="checkOtherCategory(this)">
                        <option value="">-- Select Item Type --</option>
                        <option value="Phone">Phone</option>
                        <option value="Laptop">Laptop</option>
                        <option value="Bag">Bag</option>
                        <option value="Jewellery">Jewellery</option>
                        <option value="Watch">Watch</option>
                        <option value="I.D Card">I.D Card</option>
                        <option value="Others">Others</option>
                    </select>
                </div>
                
                <div class="form-group" id="other-category-group" style="display: none;">
                    <label for="otherCategory">Please specify:</label>
                    <input type="text" class="form-control" id="otherCategory" name="otherCategory" placeholder="e.g., Water Bottle">
                </div>
                
                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea class="form-control" id="description" name="description" rows="3" placeholder="Add details like color, brand, or where you last saw it."></textarea>
                </div>
                <div class="form-group">
                    <label for="image">Upload Photo</label>
                    <input type="file" class="form-control-file" id="image" name="image" required>
                </div>

                <input type="hidden" id="latitude" name="latitude" required>
                <input type="hidden" id="longitude" name="longitude" required>

                <div class="form-group">
                    <label>Location Selection</label>
                    <div class="btn-group btn-group-toggle d-flex" data-toggle="buttons">
                        <label class="btn btn-outline-primary active" style="flex: 1; background: linear-gradient(135deg, rgba(0, 212, 255, 0.2), rgba(139, 92, 246, 0.1)); border: 1px solid var(--accent-color); color: var(--text-primary);">
                            <input type="radio" name="locationMethod" id="gpsMethod" value="gps" checked> GPS Location
                        </label>
                        <label class="btn btn-outline-primary" style="flex: 1; background: linear-gradient(135deg, rgba(0, 212, 255, 0.1), rgba(139, 92, 246, 0.1)); border: 1px solid var(--accent-color); color: var(--text-primary);">
                            <input type="radio" name="locationMethod" id="mapMethod" value="map"> Select on Map
                        </label>
                    </div>
                </div>

                <div id="gps-section">
                    <button type="button" class="btn btn-secondary btn-block" onclick="getGPSLocation()">Pinpoint Location</button>
                    <p id="gps-status" class="text-center mt-2"></p>
                </div>

                <div id="map-section" style="display: none;">
                    <div id="locationMap" style="height: 300px; border-radius: 15px; border: 2px solid var(--accent-color);"></div>
                    <p id="map-status" class="text-center mt-2 text-info">Click on the map to select your location</p>
                </div>

                <button type="submit" id="submit-btn" class="btn btn-primary btn-block mt-3" disabled>Submit Report</button>
            </form>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
    <script>
        let map = null;
        let selectedMarker = null;
        let isLocationSet = false;

        // Handle location method toggle
        document.querySelectorAll('input[name="locationMethod"]').forEach(radio => {
            radio.addEventListener('change', function() {
                const gpsSection = document.getElementById('gps-section');
                const mapSection = document.getElementById('map-section');
                
                if (this.value === 'gps') {
                    gpsSection.style.display = 'block';
                    mapSection.style.display = 'none';
                    if (map) {
                        map.remove();
                        map = null;
                    }
                } else {
                    gpsSection.style.display = 'none';
                    mapSection.style.display = 'block';
                    initMap();
                }
            });
        });

        function initMap() {
            if (map) return;
            
            // SRM Campus bounds
            const southWest = L.latLng(12.820121415555906, 80.03715285029237);
            const northEast = L.latLng(12.826401622469241, 80.05111818739935);
            const bounds = L.latLngBounds(southWest, northEast);

            map = L.map('locationMap', {
                center: [12.823040816932304, 80.0445011273556],
                zoom: 16,
                maxBounds: bounds,
                minZoom: 15
            });

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

            // Add click event to map
            map.on('click', function(e) {
                const lat = e.latlng.lat;
                const lng = e.latlng.lng;
                
                // Remove existing marker
                if (selectedMarker) {
                    map.removeLayer(selectedMarker);
                }
                
                // Add new marker
                selectedMarker = L.marker([lat, lng], {
                    icon: L.divIcon({
                        className: 'selected-location-marker',
                        html: '<div style="background: #00d4ff; border: 3px solid white; border-radius: 50%; width: 20px; height: 20px; box-shadow: 0 0 10px rgba(0, 212, 255, 0.8);"></div>',
                        iconSize: [20, 20],
                        iconAnchor: [10, 10]
                    })
                }).addTo(map);
                
                // Update form fields
                document.getElementById('latitude').value = lat;
                document.getElementById('longitude').value = lng;
                
                // Update status
                const status = document.getElementById('map-status');
                status.innerHTML = `<b>Location selected successfully!</b><br><small>Lat: ${lat.toFixed(6)}, Lon: ${lng.toFixed(6)}</small>`;
                status.className = 'text-center mt-2 text-success';
                
                // Enable submit button
                document.getElementById('submit-btn').disabled = false;
                isLocationSet = true;
            });
        }

        function checkOtherCategory(selectElement) {
            const otherCategoryGroup = document.getElementById('other-category-group');
            if (selectElement.value === 'Others') {
                otherCategoryGroup.style.display = 'block';
            } else {
                otherCategoryGroup.style.display = 'none';
            }
        }

        function getGPSLocation() {
            const status = document.getElementById('gps-status');
            const latInput = document.getElementById('latitude');
            const lonInput = document.getElementById('longitude');
            const submitBtn = document.getElementById('submit-btn');

            if (navigator.geolocation) {
                status.textContent = "Fetching location...";
                status.className = 'text-center mt-2 text-info';
                
                navigator.geolocation.getCurrentPosition(
                    function(position) {
                        const lat = position.coords.latitude;
                        const lon = position.coords.longitude;
                        
                        if (lat === 0 && lon === 0) {
                            status.textContent = "Invalid location received. Please try again.";
                            status.className = 'text-center mt-2 text-danger';
                            return;
                        }
                        
                        latInput.value = lat;
                        lonInput.value = lon;
                        
                        console.log('GPS Coordinates captured:', lat, lon);
                        
                        status.innerHTML = `<b>Location captured successfully!</b><br><small>Lat: ${lat.toFixed(6)}, Lon: ${lon.toFixed(6)}</small>`;
                        status.className = 'text-center mt-2 text-success';
                        submitBtn.disabled = false;
                        isLocationSet = true;
                    }, 
                    function(error) {
                        console.error('GPS Error:', error);
                        let errorMessage = "Unable to retrieve your location. ";
                        
                        switch(error.code) {
                            case error.PERMISSION_DENIED:
                                errorMessage += "Please allow location access and try again.";
                                break;
                            case error.POSITION_UNAVAILABLE:
                                errorMessage += "Location information is unavailable.";
                                break;
                            case error.TIMEOUT:
                                errorMessage += "Location request timed out. Please try again.";
                                break;
                            default:
                                errorMessage += "Please enable location services and try again.";
                                break;
                        }
                        
                        status.textContent = errorMessage;
                        status.className = 'text-center mt-2 text-danger';
                    },
                    {
                        enableHighAccuracy: true,
                        timeout: 10000,
                        maximumAge: 300000
                    }
                );
            } else {
                status.textContent = "Geolocation is not supported by your browser.";
                status.className = 'text-center mt-2 text-danger';
            }
        }
        
        document.querySelector('form').addEventListener('submit', function(e) {
            const lat = document.getElementById('latitude').value;
            const lon = document.getElementById('longitude').value;
            
            if (!lat || !lon || lat === '0' || lon === '0' || !isLocationSet) {
                e.preventDefault();
                alert('Please select your location before submitting.');
                return false;
            }
        });
        
    </script>

</body>
</html>

