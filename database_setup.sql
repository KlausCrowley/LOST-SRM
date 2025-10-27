-- Database setup for LostAtSRM project
-- Run this in MySQL Workbench or command line

CREATE DATABASE IF NOT EXISTS lost_srm;
USE lost_srm;

-- Create the spots table
CREATE TABLE IF NOT EXISTS spots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    latitude DOUBLE NOT NULL,
    longitude DOUBLE NOT NULL,
    description TEXT,
    image_path VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert some sample data
INSERT INTO spots (name, category, latitude, longitude, description, image_path) VALUES
('Shiva Temple', 'Academic Blocks', 12.823200041081364, 80.0430273532602, 'Main temple in the middle of the Campus', 'assets/images/temple.jpg'),
('UB Building', 'Academic Blocks', 12.823671161264024, 80.04246168953195, 'University Building', NULL),
('Java Foodcourt', 'Food/Chill Spots', 12.823324149658905, 80.04450303834683, 'Main food court with various options', 'assets/images/maxresdefault.png');

-- Verify the table was created
SELECT * FROM spots;



