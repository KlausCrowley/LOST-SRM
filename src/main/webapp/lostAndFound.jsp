<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Lost/Found Item - Lost@SRM</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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
        }
        .navbar { 
            background-color: var(--container-bg);
            box-shadow: 0 2px 4px rgba(0,0,0,0.5); 
        }
        .navbar-brand { 
            color: var(--accent-color) !important; 
            font-weight: bold; 
        }
        
        .form-container { 
            max-width: 600px; 
            margin: 3rem auto; 
            padding: 2.5rem; 
            background: var(--container-bg); 
            border-radius: 12px; 
            border: 1px solid #444;
        }
        .form-container h2 { 
            color: var(--text-primary);
            font-weight: 300;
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
            background-color: #383838;
            color: var(--text-primary);
            border: 1px solid #555;
        }
        .form-control:focus {
            background-color: #383838;
            color: var(--text-primary);
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.2rem rgba(0, 255, 198, 0.25);
        }
        .form-control::placeholder {
            color: var(--text-secondary);
        }

        .btn-primary {
            background-color: var(--accent-color);
            border-color: var(--accent-color);
            color: #000;
            font-weight: bold;
        }
        .btn-primary:disabled {
            background-color: #555;
            border-color: #666;
            cursor: not-allowed;
        }
        
        #gps-status { font-weight: 500; }
    </style>
</head>
<body>

    <!-- Header -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Lost@SRM</a>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            
            <div class="view-saved-section">
                <a href="mapView.jsp?category=Lost and Found&source=db">→ View Your Reports on the Map</a>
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

                <button type="button" class="btn btn-secondary btn-block" onclick="getGPSLocation()">Pinpoint Location</button>
                <p id="gps-status" class="text-center mt-2"></p>

                <button type="submit" id="submit-btn" class="btn btn-primary btn-block mt-3" disabled>Submit Report</button>
            </form>
        </div>
    </div>

    <script>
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
                navigator.geolocation.getCurrentPosition(function(position) {
                    latInput.value = position.coords.latitude;
                    lonInput.value = position.coords.longitude;
                    status.innerHTML = `<b>Location captured successfully!</b>`;
                    status.className = 'text-center mt-2 text-success';
                    submitBtn.disabled = false; // Enable the submit button
                }, function() {
                    status.textContent = "Unable to retrieve your location. Please enable location services.";
                    status.className = 'text-center mt-2 text-danger';
                });
            } else {
                status.textContent = "Geolocation is not supported by your browser.";
                status.className = 'text-center mt-2 text-danger';
            }
        }
    </script>

</body>
</html>

