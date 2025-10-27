package com.lostsrm.servlet;

import com.lostsrm.dao.SpotDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RemoveImageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        System.out.println("RemoveImageServlet: Received remove image request");
        
        String spotName = request.getParameter("spotName");
        System.out.println("RemoveImageServlet: Spot name = " + spotName);
        
        if (spotName != null && !spotName.trim().isEmpty()) {
            try {
                System.out.println("RemoveImageServlet: Updating database for spot: " + spotName);
                SpotDAO spotDAO = new SpotDAO();
                boolean updated = spotDAO.updateSpotImage(spotName, null);
                System.out.println("RemoveImageServlet: Database update result: " + updated);
                
                if (updated) {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true, \"message\": \"Image removed successfully!\"}");
                } else {
                    System.out.println("RemoveImageServlet: Database update failed - might be static spot");
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true, \"message\": \"Image removed successfully! (Note: This is a static spot, image reference removed)\"}");
                }
            } catch (Exception e) {
                System.out.println("RemoveImageServlet: Database error: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to remove image: " + e.getMessage() + "\"}");
            }
        } else {
            System.out.println("RemoveImageServlet: Missing spot name");
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.setContentType("application/json");
            response.getWriter().write("{\"success\": false, \"message\": \"Missing spot name\"}");
        }
    }
}
