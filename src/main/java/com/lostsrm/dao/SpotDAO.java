package com.lostsrm.dao;

import com.lostsrm.model.Spot;
import com.lostsrm.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class SpotDAO {

    public boolean addSpot(Spot spot) {
        String sql = "INSERT INTO spots (name, category, latitude, longitude, description, image_path) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, spot.getName());
            pstmt.setString(2, spot.getCategory());
            pstmt.setDouble(3, spot.getLatitude());
            pstmt.setDouble(4, spot.getLongitude());
            pstmt.setString(5, spot.getDescription());
            pstmt.setString(6, spot.getImagePath());

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Spot> getAllSpots() {
        List<Spot> spots = new ArrayList<>();
        String sql = "SELECT * FROM spots";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Spot spot = new Spot();
                spot.setId(rs.getInt("id"));
                spot.setName(rs.getString("name"));
                spot.setCategory(rs.getString("category"));
                spot.setLatitude(rs.getDouble("latitude"));
                spot.setLongitude(rs.getDouble("longitude"));
                spot.setDescription(rs.getString("description"));
                spot.setImagePath(rs.getString("image_path"));
                spots.add(spot);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return spots;
    }

    public boolean updateSpotImage(String spotName, String imagePath) {
        String sql = "UPDATE spots SET image_path = ? WHERE name = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, imagePath);
            pstmt.setString(2, spotName);

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean removeSpot(int spotId) {
        String sql = "DELETE FROM spots WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, spotId);

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

