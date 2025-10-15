package com.lostsrm.model;

/**
 * This class represents a single spot on campus.
 * It holds all the information for a location, such as its name, coordinates, and image path.
 */
public class Spot {
    private int id;
    private String name;
    private String category;
    private double latitude;
    private double longitude;
    private String description;
    private String imagePath;

    // A no-argument constructor is good practice
    public Spot() {}

    /**
     * Constructor to create a new Spot object.
     * @param name The name or nickname of the spot.
     * @param category The category (e.g., Food, Chill, Study).
     * @param latitude The GPS latitude.
     * @param longitude The GPS longitude.
     * @param description A short description of the spot.
     * @param imagePath The relative path to the uploaded image.
     */
    public Spot(String name, String category, double latitude, double longitude, String description, String imagePath) {
        this.name = name;
        this.category = category;
        this.latitude = latitude;
        this.longitude = longitude;
        this.description = description;
        this.imagePath = imagePath;
    }

    // --- Getters and Setters for all fields ---

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public double getLatitude() {
        return latitude;
    }

    public void setLatitude(double latitude) {
        this.latitude = latitude;
    }

    public double getLongitude() {
        return longitude;
    }

    public void setLongitude(double longitude) {
        this.longitude = longitude;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
}

