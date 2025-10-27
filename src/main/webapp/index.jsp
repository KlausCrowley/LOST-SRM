<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lost@SRM - Campus Navigation</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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
        
        * {
            box-sizing: border-box;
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

        .welcome-section {
            padding: 6rem 0;
            text-align: center;
            position: relative;
            z-index: 1;
        }
        
        .welcome-section h1 {
            font-family: 'Orbitron', monospace;
            font-weight: 900;
            font-size: 4rem;
            background: linear-gradient(135deg, var(--accent-color), var(--neon-blue));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-shadow: 0 0 30px var(--accent-glow);
            margin-bottom: 1.5rem;
            animation: glow 2s ease-in-out infinite alternate;
        }
        
        @keyframes glow {
            from { text-shadow: 0 0 20px var(--accent-glow); }
            to { text-shadow: 0 0 40px var(--neon-glow), 0 0 60px var(--accent-glow); }
        }
        
        .welcome-section .lead {
            color: var(--text-secondary);
            font-size: 1.3rem;
            font-weight: 300;
            letter-spacing: 1px;
        }

        .section-title { 
            margin-top: 3rem; 
            margin-bottom: 3rem; 
            text-align: center; 
            color: var(--text-primary); 
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            font-size: 2.5rem;
            position: relative;
        }
        
        .section-title::after {
            content: '';
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, var(--accent-color), var(--neon-blue));
            border-radius: 2px;
        }

        .category-card {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.15) 0%, rgba(139, 92, 246, 0.1) 50%, rgba(0, 0, 0, 0.8) 100%);
            border-radius: 20px;
            padding: 2.5rem;
            text-align: center;
            text-decoration: none;
            color: var(--text-primary);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            display: block;
            border: 2px solid transparent;
            height: 100%;
            position: relative;
            overflow: hidden;
            backdrop-filter: blur(15px);
        }
        
        .category-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 212, 255, 0.3), rgba(139, 92, 246, 0.2), transparent);
            transition: left 0.6s;
        }
        
        .category-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 20px 60px rgba(0, 212, 255, 0.4), 0 0 40px var(--accent-glow), 0 0 60px var(--purple-glow);
            border-color: var(--accent-color);
            color: var(--accent-color);
            text-decoration: none;
        }
        
        .category-card:hover::before {
            left: 100%;
        }
        
        .category-card h3 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 1rem;
            position: relative;
            z-index: 1;
        }
        
        .category-card p {
            color: var(--text-secondary);
            font-size: 1.1rem;
            line-height: 1.5;
            position: relative;
            z-index: 1;
        }
        
        .upcoming-events-container {
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.1) 0%, rgba(0, 0, 0, 0.8) 100%);
            border-radius: 20px;
            padding: 3rem;
            margin-top: 4rem;
            border: 2px solid var(--accent-color);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5), 0 0 40px var(--accent-glow);
            position: relative;
            z-index: 1;
            backdrop-filter: blur(10px);
        }
        
        .event-box {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.5rem;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, rgba(0, 212, 255, 0.1) 0%, rgba(0, 0, 0, 0.6) 100%);
            border-radius: 15px;
            border-left: 5px solid var(--accent-color);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .event-box:hover {
            transform: translateX(10px);
            box-shadow: 0 10px 30px rgba(0, 212, 255, 0.3);
            border-left-color: var(--neon-blue);
        }
        
        .event-box::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 212, 255, 0.1), transparent);
            transition: left 0.5s;
        }
        
        .event-box:hover::before {
            left: 100%;
        }
        
        .event-name {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 600;
            font-size: 1.1rem;
            position: relative;
            z-index: 1;
        }
        
        .event-date {
            font-style: italic;
            color: var(--text-secondary);
            font-size: 0.95rem;
            position: relative;
            z-index: 1;
        }

        footer { 
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            color: var(--text-secondary); 
            padding: 2rem 0; 
            margin-top: 4rem; 
            text-align: center;
            border-top: 2px solid var(--accent-color);
            position: relative;
            z-index: 1;
        }
        
        footer p {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 300;
            letter-spacing: 1px;
        }
        
        /* Custom scrollbar */
        ::-webkit-scrollbar {
            width: 12px;
        }
        
        ::-webkit-scrollbar-track {
            background: rgba(0, 0, 0, 0.3);
            border-radius: 6px;
        }
        
        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, var(--accent-color), var(--neon-blue));
            border-radius: 6px;
        }
        
        ::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, var(--neon-blue), var(--accent-color));
        }
        
        /* Responsive design */
        @media (max-width: 768px) {
            .welcome-section h1 {
                font-size: 2.5rem;
            }
            
            .category-card {
                padding: 1.5rem;
            }
            
            .category-card h3 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>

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

        <div class="upcoming-events-container">
             <h2 class="section-title">Upcoming Events</h2>
             <div id="events-list">
                <div class="event-box">
                    <span class="event-name">GeoHack Hackathon</span>
                    <span class="event-date">October 26th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">HackNWin event</span>
                    <span class="event-date">October 28th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">Aarushh event</span>
                    <span class="event-date">November 14th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">Milan event</span>
                    <span class="event-date">November 25th 2025</span>
                </div>
                <div class="event-box">
                    <span class="event-name">Roadshow event outside of TP</span>
                    <span class="event-date">November 11th 2025</span>
                </div>
             </div>
        </div>

    </div>

    <footer>
        <p>&copy; 2025 Lost@SRM. A modernized campus experience.</p>
    </footer>

    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

