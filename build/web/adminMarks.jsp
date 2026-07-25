<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="com.portal.util.DBConnection" %>
<%@ page import="java.sql.*" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    Connection con = DBConnection.getConnection();
    StudentDAO dao = new StudentDAO();
    dao.ensureMarksSchema(con);
    PreparedStatement ps = con.prepareStatement(
        "SELECT s.id AS student_id, m.semester, m.subject, "
        + "SUM(CASE WHEN m.exam='Mid' THEN m.marks ELSE 0 END) AS mid_marks, "
        + "SUM(CASE WHEN m.exam='Final' THEN m.marks ELSE 0 END) AS final_marks "
        + "FROM marks m JOIN students s ON s.id=m.student_id "
        + "GROUP BY s.id, m.semester, m.subject ORDER BY s.id, m.semester, m.subject"
    );
    ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Marks Management</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <div class="portal-shell">
            <header class="topbar">
                <div class="topbar-inner">
                    <div class="brand-lockup">
                        <div class="portal-logo">U</div>
                        <h1>Admin Portal</h1>
                    </div>
                    <div class="user-strip">
                        <span>Admin User</span>
                        <a class="logout-link" href="LogoutServlet">Logout</a>
                    </div>
                </div>
            </header>

            <main class="layout">
                <section class="app-card">
                    <nav class="tabs">
                        <a class="nav-link" href="admin.jsp">Students</a>
                        <a class="nav-link active" href="adminMarks.jsp">Marks</a>
                        <a class="nav-link" href="adminAttendance.jsp">Attendance</a>
                        <a class="nav-link" href="adminSubjects.jsp">Subjects</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Marks Management</h2>
                            <a class="button" href="adminMarksAdd.jsp">+ Add Marks</a>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Student ID</th>
                                        <th>Semester</th>
                                        <th>Subject</th>
                                        <th>Mid Term</th>
                                        <th>Final Exam</th>
                                        <th>Total</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% while (rs.next()) {
                                        int mid = rs.getInt("mid_marks");
                                        int finalExam = rs.getInt("final_marks");
                                    %>
                                    <tr>
                                        <td>S<%= String.format("%03d", rs.getInt("student_id")) %></td>
                                        <td><%= rs.getString("semester") %></td>
                                        <td><%= rs.getString("subject") %></td>
                                        <td><%= mid %></td>
                                        <td><%= finalExam %></td>
                                        <td><strong><%= mid + finalExam %></strong></td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </section>
            </main>
        </div>
    </body>
</html>
