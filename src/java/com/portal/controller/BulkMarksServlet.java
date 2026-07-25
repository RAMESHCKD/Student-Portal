
package com.portal.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// ✅ SQL Imports
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

// ✅ DB Utility
import com.portal.util.DBConnection;

@WebServlet("/BulkMarksServlet")
public class BulkMarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        // 🔹 Get common inputs
        String exam = request.getParameter("exam");
        String subject = request.getParameter("subject");

        try {
            // 🔹 DB Connection
            Connection con = DBConnection.getConnection();

            // 🔹 Fetch all students
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(
                "SELECT id FROM students WHERE role='student'"
            );

            // 🔹 Loop through all students
            while (rs.next()) {
                int id = rs.getInt("id");

                // 🔹 Get marks from form (dynamic field name)
                String marksStr = request.getParameter("marks_" + id);

                if (marksStr != null && !marksStr.trim().isEmpty()) {

                    int marks = Integer.parseInt(marksStr);

                    // 🔹 Insert marks
                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO marks(student_id, subject, exam, marks) VALUES(?,?,?,?)"
                    );

                    ps.setInt(1, id);
                    ps.setString(2, subject);
                    ps.setString(3, exam);
                    ps.setInt(4, marks);

                    ps.executeUpdate();
                }
            }

            // 🔹 Redirect after success
            response.sendRedirect("admin.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
