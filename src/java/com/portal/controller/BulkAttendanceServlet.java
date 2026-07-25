package com.portal.controller;

import com.portal.dao.StudentDAO;
import com.portal.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/BulkAttendanceServlet")
public class BulkAttendanceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        String semester = valueOrDefault(request.getParameter("semester"), "Sem 1");
        String subject = valueOrDefault(request.getParameter("subject"), "General");

        try {
            Connection con = DBConnection.getConnection();
            new StudentDAO().ensureAttendanceSchema(con);

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT id FROM students WHERE role='student'");

            while (rs.next()) {
                int id = rs.getInt("id");
                String totalStr = request.getParameter("total_" + id);
                String attendedStr = request.getParameter("attended_" + id);

                if (totalStr != null && attendedStr != null
                        && !totalStr.trim().isEmpty() && !attendedStr.trim().isEmpty()) {

                    int total = Integer.parseInt(totalStr);
                    int attended = Integer.parseInt(attendedStr);

                    PreparedStatement delete = con.prepareStatement(
                            "DELETE FROM attendance WHERE student_id=? AND semester=? AND subject=?"
                    );
                    delete.setInt(1, id);
                    delete.setString(2, semester);
                    delete.setString(3, subject);
                    delete.executeUpdate();

                    PreparedStatement ps = con.prepareStatement(
                            "INSERT INTO attendance(student_id, semester, subject, total_classes, attended) VALUES(?,?,?,?,?)"
                    );
                    ps.setInt(1, id);
                    ps.setString(2, semester);
                    ps.setString(3, subject);
                    ps.setInt(4, total);
                    ps.setInt(5, attended);
                    ps.executeUpdate();
                }
            }

            response.sendRedirect("adminAttendance.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminAttendance.jsp");
        }
    }

    private String valueOrDefault(String value, String fallback) {
        if (value == null || value.trim().isEmpty()) {
            return fallback;
        }
        return value.trim();
    }
}
