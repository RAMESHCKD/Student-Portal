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
    new StudentDAO().ensureAttendanceSchema(con);
    PreparedStatement ps = con.prepareStatement(
        "SELECT student_id, semester, subject, attended, total_classes FROM attendance ORDER BY student_id, semester, subject"
    );
    ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Attendance Management</title>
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
                        <a class="nav-link" href="adminMarks.jsp">Marks</a>
                        <a class="nav-link active" href="adminAttendance.jsp">Attendance</a>
                        <a class="nav-link" href="adminSubjects.jsp">Subjects</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Attendance Management</h2>
                            <a class="button" href="adminAttendanceAdd.jsp">+ Add Attendance</a>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Student ID</th>
                                        <th>Semester</th>
                                        <th>Subject</th>
                                        <th>Present</th>
                                        <th>Total</th>
                                        <th>Percentage</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% while (rs.next()) {
                                        int present = rs.getInt("attended");
                                        int total = rs.getInt("total_classes");
                                        double percent = total == 0 ? 0 : (present * 100.0) / total;
                                    %>
                                    <tr>
                                        <td>S<%= String.format("%03d", rs.getInt("student_id")) %></td>
                                        <td><%= rs.getString("semester") %></td>
                                        <td><%= rs.getString("subject") %></td>
                                        <td><%= present %></td>
                                        <td><%= total %></td>
                                        <td><%= String.format("%.0f", percent) %>%</td>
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
