<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="com.portal.model.Subject" %>
<%@ page import="com.portal.util.DBConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    Connection con = DBConnection.getConnection();
    new StudentDAO().ensureStudentSchema(con);
    ResultSet students = con.createStatement().executeQuery("SELECT id, name FROM students WHERE role='student' ORDER BY id");
    List<Subject> subjects = new StudentDAO().getAllSubjects();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Attendance</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <main class="modal-page">
            <section class="modal-card">
                <div class="modal-head">
                    <h2>Add Attendance</h2>
                    <a class="close" href="adminAttendance.jsp">&times;</a>
                </div>
                <form action="UpdateAttendanceServlet" method="post">
                    <div class="field">
                        <label for="student">Student</label>
                        <select class="select" id="student" name="id" required>
                            <option value="">Select Student</option>
                            <% while (students.next()) { %>
                                <option value="<%= students.getInt("id") %>">S<%= String.format("%03d", students.getInt("id")) %> - <%= students.getString("name") %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="field">
                        <label for="semester">Semester</label>
                        <select class="select" id="semester" name="semester" required>
                            <option value="">Select Semester</option>
                            <% for (int i = 1; i <= 8; i++) { %>
                                <option value="Semester <%= i %>">Semester <%= i %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="field">
                        <label for="subject">Subject</label>
                        <select class="select" id="subject" name="subject" required>
                            <option value="">Select Subject</option>
                            <% for (Subject subject : subjects) { %>
                                <option value="<%= subject.getName() %>"><%= subject.getName() %> (<%= subject.getSemester() %>)</option>
                            <% } %>
                        </select>
                    </div>
                    <div class="grid">
                        <div class="field">
                            <label for="attended">Present</label>
                            <input class="input" type="number" id="attended" name="attended" value="0" min="0" required>
                        </div>
                        <div class="field">
                            <label for="total">Total Classes</label>
                            <input class="input" type="number" id="total" name="total" value="0" min="0" required>
                        </div>
                    </div>
                    <div class="grid">
                        <a class="button secondary" href="adminAttendance.jsp">Cancel</a>
                        <button class="button" type="submit">Save</button>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>
