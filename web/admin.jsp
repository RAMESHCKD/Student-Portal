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
    new StudentDAO().ensureStudentSchema(con);
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM students WHERE role='student' ORDER BY id");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Management</title>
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
                        <a class="nav-link active" href="admin.jsp">Students</a>
                        <a class="nav-link" href="adminMarks.jsp">Marks</a>
                        <a class="nav-link" href="adminAttendance.jsp">Attendance</a>
                        <a class="nav-link" href="adminSubjects.jsp">Subjects</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Student Management</h2>
                            <a class="button" href="adminStudentAdd.jsp">+ Add Student</a>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Name</th>
                                        <th>Email</th>
                                        <th>Program</th>
                                        <th>Semester</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% while (rs.next()) { %>
                                    <tr>
                                        <td>S<%= String.format("%03d", rs.getInt("id")) %></td>
                                        <td><%= rs.getString("name") %></td>
                                        <td><%= rs.getString("email") %></td>
                                        <td><%= rs.getString("course") %></td>
                                        <td><%= rs.getString("semester") %></td>
                                        <td>
                                            <div class="actions">
                                                <a class="button icon" href="editStudent.jsp?id=<%= rs.getInt("id") %>">Edit</a>
                                                <a class="button danger" href="deleteStudent?id=<%= rs.getInt("id") %>">Delete</a>
                                            </div>
                                        </td>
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
