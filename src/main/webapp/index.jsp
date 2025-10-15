<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lost@SRM - Campus Navigation</title>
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
            font-size: 1.5rem; 
        }

        .welcome-section {
            padding: 4rem 0;
            text-align: center;
        }
        .welcome-section h1 {
            font-weight: 700; /* Bolding the welcome text */
            font-size: 3rem;
        }
        .welcome-section .lead {
            color: var(--text-secondary);
        }

        .section-title { 
            margin-top: 2rem; 
            margin-bottom: 2rem; 
            text-align: center; 
            color: var(--text-primary); 
            font-weight: 300; 
        }

        .category-card {
            background-color: var(--container-bg);
            border-radius: 12px;
            padding: 2rem;
            text-align: center;
            text-decoration: none;
            color: var(--text-primary);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: block;
            border: 1px solid #444;
            height: 100%;
        }
        .category-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 8px 30px rgba(0, 255, 198, 0.2);
            color: var(--accent-color);
            text-decoration: none;
        }
        .category-card h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }
        .category-card p {
            color: var(--text-secondary);
        }
        
        .upcoming-events-container {
            background-color: var(--container-bg);
            border-radius: 12px;
            padding: 2rem;
            margin-top: 3rem;
            border: 1px solid #444;
        }
        .event-box {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            margin-bottom: 0.5rem;
            background-color: var(--dark-bg);
            border-radius: 8px;
            border-left: 5px solid var(--accent-color);
        }
        .event-name {
            font-weight: bold;
        }
        .event-date {
            font-style: italic;
            color: var(--text-secondary);
        }

        footer { 
            background-color: var(--container-bg); 
            color: var(--text-secondary); 
            padding: 1.5rem 0; 
            margin-top: 3rem; 
            text-align: center; 
        }
    </style>
</head>
<body>

    <!-- Header -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">Lost@SRM</a>
        </div>
    </nav>

    <div class="container">

        <div class="welcome-section">
            <h1>Find Your Way on Campus</h1>
            <p class="lead">Explore academic blocks, find the best chill spots, or report a lost item.</p>
        </div>
        
        <!-- Category Navigation -->
        <div class="row">
            <div class="col-lg-3 col-md-6 mb-4">
                <a href="mapView.jsp?category=Academic Blocks" class="category-card">
                    <h3>Academic Blocks</h3>
                    <p>Find lecture halls, labs, and offices.</p>
                </a>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <a href="mapView.jsp?category=Food/Chill Spots" class="category-card">
                    <h3>Food & Chill Spots</h3>
                    <p>Discover canteens, cafes, and hangouts.</p>
                </a>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <a href="lostAndFound.jsp" class="category-card">
                    <h3>Lost & Found</h3>
                    <p>Report a lost or found item with its location.</p>
                </a>
            </div>
            <div class="col-lg-3 col-md-6 mb-4">
                <a href="addSpot.jsp" class="category-card">
                    <h3>Add a Spot</h3>
                    <p>Contribute a new landmark or hidden gem.</p>
                </a>
            </div>
        </div>

        <!-- Upcoming Events -->
        <div class="upcoming-events-container">
             <h2 class="section-title">Upcoming Events</h2>
             <div id="events-list">
                <div class="event-box">
                    <span class="event-name">Aarushh event</span>
                    <span class="event-date">October 14th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">Milan event</span>
                    <span class="event-date">October 25th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">Roadshow event outside of TP</span>
                    <span class="event-date">November 11th 2025</span>
                </div>
             </div>
        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Lost@SRM. A modernized campus experience.</p>
    </footer>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

