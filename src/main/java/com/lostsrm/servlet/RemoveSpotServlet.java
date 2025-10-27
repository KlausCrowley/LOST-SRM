package com.lostsrm.servlet;

import com.lostsrm.dao.SpotDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RemoveSpotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        System.out.println("RemoveSpotServlet: Received remove spot request");
        
        String spotIdStr = request.getParameter("spotId");
        System.out.println("RemoveSpotServlet: Spot ID = " + spotIdStr);
        
        if (spotIdStr != null && !spotIdStr.trim().isEmpty()) {
            try {
                int spotId = Integer.parseInt(spotIdStr);
                
                System.out.println("RemoveSpotServlet: Removing spot with ID: " + spotId);
                SpotDAO spotDAO = new SpotDAO();
                boolean removed = spotDAO.removeSpot(spotId);
                System.out.println("RemoveSpotServlet: Database removal result: " + removed);
                
                if (removed) {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true, \"message\": \"Spot removed successfully!\"}");
                } else {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": false, \"message\": \"Failed to remove spot. Spot may not exist.\"}");
                }
            } catch (NumberFormatException e) {
                System.out.println("RemoveSpotServlet: Invalid spot ID format: " + spotIdStr);
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Invalid spot ID format\"}");
            } catch (Exception e) {
                System.out.println("RemoveSpotServlet: Database error: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to remove spot: " + e.getMessage() + "\"}");
            }
        } else {
            System.out.println("RemoveSpotServlet: Missing spot ID");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.setContentType("application/json");
            response.getWriter().write("{\"success\": false, \"message\": \"Missing spot ID\"}");
        }
    }
}
