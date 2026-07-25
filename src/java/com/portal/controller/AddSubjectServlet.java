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

@WebServlet("/AddSubjectServlet")
public class AddSubjectServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        String code = request.getParameter("code");
        String name = request.getParameter("name");
        String semester = request.getParameter("semester");
        String id = request.getParameter("id");

        try {
            Connection con = DBConnection.getConnection();
            new StudentDAO().ensureSubjectSchema(con);

            PreparedStatement ps;
            if (id != null && !id.trim().isEmpty()) {
                ps = con.prepareStatement("UPDATE subjects SET code=?, name=?, semester=? WHERE id=?");
                ps.setString(1, code);
                ps.setString(2, name);
                ps.setString(3, semester);
                ps.setInt(4, Integer.parseInt(id));
            } else {
                ps = con.prepareStatement(
                        "INSERT INTO subjects(code, name, semester) VALUES(?,?,?) "
                        + "ON DUPLICATE KEY UPDATE name=VALUES(name), semester=VALUES(semester)"
                );
                ps.setString(1, code);
                ps.setString(2, name);
                ps.setString(3, semester);
            }
            ps.executeUpdate();

            response.sendRedirect("adminSubjects.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminSubjects.jsp");
        }
    }
}
