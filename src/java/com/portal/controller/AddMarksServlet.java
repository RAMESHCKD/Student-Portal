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

@WebServlet("/AddMarksServlet")
public class AddMarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.jsp");
            return;
        }

        int studentId = Integer.parseInt(request.getParameter("student_id"));
        String semester = request.getParameter("semester");
        String subject = request.getParameter("subject");
        int mid = Integer.parseInt(request.getParameter("mid"));
        int finalExam = Integer.parseInt(request.getParameter("final"));

        try {
            Connection con = DBConnection.getConnection();
            new StudentDAO().ensureMarksSchema(con);

            deleteExisting(con, studentId, semester, subject, "Mid");
            deleteExisting(con, studentId, semester, subject, "Final");
            insertMarks(con, studentId, semester, subject, "Mid", mid);
            insertMarks(con, studentId, semester, subject, "Final", finalExam);

            response.sendRedirect("adminMarks.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminMarks.jsp");
        }
    }

    private void deleteExisting(Connection con, int studentId, String semester, String subject, String exam) throws Exception {
        PreparedStatement ps = con.prepareStatement(
                "DELETE FROM marks WHERE student_id=? AND semester=? AND subject=? AND exam=?"
        );
        ps.setInt(1, studentId);
        ps.setString(2, semester);
        ps.setString(3, subject);
        ps.setString(4, exam);
        ps.executeUpdate();
    }

    private void insertMarks(Connection con, int studentId, String semester, String subject, String exam, int marks) throws Exception {
        PreparedStatement ps = con.prepareStatement(
                "INSERT INTO marks(student_id, subject, exam, marks, semester) VALUES(?,?,?,?,?)"
        );
        ps.setInt(1, studentId);
        ps.setString(2, subject);
        ps.setString(3, exam);
        ps.setInt(4, marks);
        ps.setString(5, semester);
        ps.executeUpdate();
    }
}
