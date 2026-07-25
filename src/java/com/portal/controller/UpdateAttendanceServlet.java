package com.portal.controller;

import com.portal.dao.StudentDAO;
import com.portal.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdateAttendanceServlet")
public class UpdateAttendanceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String semester = valueOrDefault(request.getParameter("semester"), "Semester 1");
        String subject = valueOrDefault(request.getParameter("subject"), "General");
        int total = Integer.parseInt(request.getParameter("total"));
        int attended = Integer.parseInt(request.getParameter("attended"));

        try {
            Connection con = DBConnection.getConnection();
            new StudentDAO().ensureAttendanceSchema(con);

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
