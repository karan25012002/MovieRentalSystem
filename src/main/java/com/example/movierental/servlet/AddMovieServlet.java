package com.example.movierental;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class AddMovieServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String price = req.getParameter("rental_price");
        String director = req.getParameter("director");
        String nationality = req.getParameter("nationality");

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("INSERT INTO movies (title, rental_price, director, nationality) VALUES (?,?,?,?)")) {
            ps.setString(1, title);
            ps.setBigDecimal(2, new java.math.BigDecimal(price));
            ps.setString(3, director);
            ps.setString(4, nationality);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }

        resp.sendRedirect("list");
    }
