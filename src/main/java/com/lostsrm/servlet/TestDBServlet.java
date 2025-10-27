package com.lostsrm.servlet;

import com.lostsrm.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class TestDBServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        
        StringBuilder html = new StringBuilder();
        html.append("<html><head><title>Database Test</title></head><body>");
        html.append("<h2>Database Connection Test</h2>");
        
        try {
            Connection conn = DBConnection.getConnection();
            if (conn != null && !conn.isClosed()) {
                html.append("<p style='color: green;'>[SUCCESS] Database connection successful!</p>");
                
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM spots");
                if (rs.next()) {
                    int count = rs.getInt("count");
                    html.append("<p style='color: green;'>[SUCCESS] Database query successful! Found " + count + " spots in database.</p>");
                }
                
                rs = stmt.executeQuery("SELECT * FROM spots LIMIT 10");
                html.append("<h3>Spots in Database:</h3>");
                html.append("<table border='1' style='border-collapse: collapse;'>");
                html.append("<tr><th>ID</th><th>Name</th><th>Category</th><th>Latitude</th><th>Longitude</th><th>Image Path</th></tr>");
                
                while (rs.next()) {
                    html.append("<tr>");
                    html.append("<td>").append(rs.getInt("id")).append("</td>");
                    html.append("<td>").append(rs.getString("name")).append("</td>");
                    html.append("<td>").append(rs.getString("category")).append("</td>");
                    html.append("<td>").append(rs.getDouble("latitude")).append("</td>");
                    html.append("<td>").append(rs.getDouble("longitude")).append("</td>");
                    html.append("<td>").append(rs.getString("image_path") != null ? rs.getString("image_path") : "NULL").append("</td>");
                    html.append("</tr>");
                }
                html.append("</table>");
                
                rs.close();
                stmt.close();
                conn.close();
            } else {
                html.append("<p style='color: red;'>[ERROR] Database connection failed!</p>");
            }
        } catch (Exception e) {
            html.append("<p style='color: red;'>[ERROR] Database error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
        
        html.append("</body></html>");
        response.getWriter().write(html.toString());
    }
}

