package com.lostsrm.servlet;

import com.lostsrm.dao.SpotDAO;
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
public class UploadImageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final String UPLOAD_DIRECTORY = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        System.out.println("UploadImageServlet: Received upload request");
        System.out.println("UploadImageServlet: Content-Type: " + request.getContentType());
        System.out.println("UploadImageServlet: Content-Length: " + request.getContentLength());
        
        String spotName = null;
        String fileName = null;
        String relativeFilePath = null;

        if (ServletFileUpload.isMultipartContent(request)) {
            System.out.println("UploadImageServlet: Multipart content detected");
            try {
                List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
                String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                for (FileItem item : multiparts) {
                    if (item.isFormField()) {
                        String fieldName = item.getFieldName();
                        String fieldValue = item.getString();
                        System.out.println("UploadImageServlet: Form field - " + fieldName + " = " + fieldValue);
                        
                        if (fieldName.equals("spotName")) {
                            spotName = fieldValue;
                            System.out.println("UploadImageServlet: Spot name set to: " + spotName);
                        }
                    } else {
                        fileName = new File(item.getName()).getName();
                        System.out.println("UploadImageServlet: File name = " + fileName);
                        if (fileName != null && !fileName.isEmpty()) {
                            String fileExtension = fileName.substring(fileName.lastIndexOf('.'));
                            String safeSpotName = (spotName != null) ? spotName.replaceAll("[^a-zA-Z0-9]", "_") : "unknown_spot";
                            String uniqueFileName = safeSpotName + "_" + System.currentTimeMillis() + fileExtension;
                            
                            String filePath = uploadPath + File.separator + uniqueFileName;
                            System.out.println("UploadImageServlet: Saving file to: " + filePath);
                            item.write(new File(filePath));
                            relativeFilePath = UPLOAD_DIRECTORY + "/" + uniqueFileName;
                            System.out.println("UploadImageServlet: Relative path = " + relativeFilePath);
                        }
                    }
                }
            } catch (Exception ex) {
                System.err.println("UploadImageServlet: Exception during file processing: " + ex.getMessage());
                ex.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"File upload failed: " + ex.getMessage() + "\"}");
                return;
            }
        }

        System.out.println("UploadImageServlet: Final values - spotName: " + spotName + ", relativeFilePath: " + relativeFilePath);
        
        if (spotName != null && relativeFilePath != null) {
            try {
                System.out.println("UploadImageServlet: Updating database for spot: " + spotName);
                SpotDAO spotDAO = new SpotDAO();
                boolean updated = spotDAO.updateSpotImage(spotName, relativeFilePath);
                System.out.println("UploadImageServlet: Database update result: " + updated);
                
                if (updated) {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true, \"message\": \"Image uploaded successfully!\", \"imagePath\": \"" + relativeFilePath + "\"}");
                } else {
                    System.out.println("UploadImageServlet: Database update failed - might be static spot, but file uploaded successfully");
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true, \"message\": \"Image uploaded successfully! (Note: This is a static spot, image saved but not linked to database)\", \"imagePath\": \"" + relativeFilePath + "\"}");
                }
            } catch (Exception e) {
                System.out.println("UploadImageServlet: Database error: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Image uploaded successfully! (Note: Database update failed, but file saved)\", \"imagePath\": \"" + relativeFilePath + "\"}");
            }
        } else {
            System.out.println("UploadImageServlet: Missing required fields - spotName: " + spotName + ", relativeFilePath: " + relativeFilePath);
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"success\": false, \"message\": \"Missing required fields\"}");
        }
    }
}
