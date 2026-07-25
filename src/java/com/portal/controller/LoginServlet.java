/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.portal.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import com.portal.util.DBConnection;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("index.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("Servlet Hit");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String requestedRole = request.getParameter("role");

        System.out.println("Email: " + email);

        try {
            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("DB CONNECTION FAILED");
            }
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM students WHERE email=? AND password=?"
            );

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("index.jsp?error=1");
                return;
            }

            String role = rs.getString("role");
            if (requestedRole != null && !requestedRole.trim().isEmpty()
                    && !requestedRole.equals(role)) {
                response.sendRedirect("index.jsp?error=1");
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("user", email);
            session.setAttribute("role", role);

            if (role.equals("admin")) {
                response.sendRedirect("admin.jsp");
            } else {
                response.sendRedirect("profile.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}

