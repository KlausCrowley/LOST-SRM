package com.lostsrm.servlet;

import com.lostsrm.dao.SpotDAO;
import com.lostsrm.model.Spot;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.util.List;

@MultipartConfig
public class AddSpotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final String UPLOAD_DIRECTORY = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = null;
        String category = null;
        double latitude = 0.0;
        double longitude = 0.0;
        String description = null;
        String fileName = null;
        String relativeFilePath = null;

        if (ServletFileUpload.isMultipartContent(request)) {
            try {
                List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
                String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                for (FileItem item : multiparts) {
                    if (item.isFormField()) {
                        // Process regular form fields
                        String fieldName = item.getFieldName();
                        String fieldValue = item.getString();
                        
                        System.out.println("Processing Field: " + fieldName + " = " + fieldValue); // Debugging line

                        if (fieldName.equals("name")) name = fieldValue;
                        if (fieldName.equals("category")) category = fieldValue;
                        if (fieldName.equals("description")) description = fieldValue;
                        
                        // --- ROBUST COORDINATE PARSING ---
                        if (fieldName.equals("latitude")) {
                            if (fieldValue != null && !fieldValue.trim().isEmpty()) {
                                latitude = Double.parseDouble(fieldValue);
                            } else {
                                System.err.println("ERROR: Latitude was empty or null.");
                            }
                        }
                        if (fieldName.equals("longitude")) {
                             if (fieldValue != null && !fieldValue.trim().isEmpty()) {
                                longitude = Double.parseDouble(fieldValue);
                            } else {
                                System.err.println("ERROR: Longitude was empty or null.");
                            }
                        }
                        // ------------------------------------

                    } else {
                        // Process file upload
                        fileName = new File(item.getName()).getName();
                        if (fileName != null && !fileName.isEmpty()) {
                            String filePath = uploadPath + File.separator + fileName;
                            item.write(new File(filePath));
                            relativeFilePath = UPLOAD_DIRECTORY + "/" + fileName;
                        }
                    }
                }
            } catch (Exception ex) {
                request.setAttribute("message", "File Upload Failed due to " + ex);
                System.err.println("SERVLET ERROR: Exception during multipart processing.");
                ex.printStackTrace();
            }
        } else {
            request.setAttribute("message", "This servlet only handles file upload requests.");
        }
        
        System.out.println("Final Coordinates to be saved: Lat=" + latitude + ", Lon=" + longitude); // Final check

        if (name != null && category != null && latitude != 0.0 && longitude != 0.0) {
            Spot spot = new Spot(name, category, latitude, longitude, description, relativeFilePath);
            SpotDAO spotDAO = new SpotDAO();
            if (spotDAO.addSpot(spot)) {
                response.sendRedirect("index.jsp?status=success");
            } else {
                response.sendRedirect("addSpot.jsp?status=dberror");
            }
        } else {
             System.err.println("SERVLET ERROR: One of the required fields was null or coordinates were 0.0. Aborting save.");
             // Better error redirection
             if (latitude == 0.0 || longitude == 0.0) {
                 // Determine which page the error came from to redirect correctly
                 String referer = request.getHeader("Referer");
                 if (referer != null && referer.contains("lostAndFound.jsp")) {
                     response.sendRedirect("lostAndFound.jsp?status=nogps");
                 } else {
                     response.sendRedirect("addSpot.jsp?status=nogps");
                 }
             } else {
                 response.sendRedirect("addSpot.jsp?status=formerror");
             }
        }
    }
}

