/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.portal.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// ✅ SQL imports
import java.sql.Connection;
import java.sql.PreparedStatement;

// ✅ DB utility
import com.portal.util.DBConnection;

@WebServlet("/UpdateMarksServlet")
public class UpdateMarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        // 🔹 Get data from form
        int id = Integer.parseInt(request.getParameter("id"));
        String subject = request.getParameter("subject");
        int marks = Integer.parseInt(request.getParameter("marks"));

        try {
            // 🔹 DB connection
            Connection con = DBConnection.getConnection();

            // 🔹 Update query
            PreparedStatement ps = con.prepareStatement(
                "UPDATE marks SET marks=? WHERE student_id=? AND subject=?"
            );

            ps.setInt(1, marks);
            ps.setInt(2, id);
            ps.setString(3, subject);

            ps.executeUpdate();

            // 🔹 Redirect back
            response.sendRedirect("admin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
