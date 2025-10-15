package com.lostsrm.servlet;

import com.google.gson.Gson;
import com.lostsrm.dao.SpotDAO;
import com.lostsrm.model.Spot;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class GetSpotsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        SpotDAO spotDAO = new SpotDAO();
        List<Spot> spots = spotDAO.getAllSpots();

        Gson gson = new Gson();
        String jsonSpots = gson.toJson(spots);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jsonSpots);
    }
}

