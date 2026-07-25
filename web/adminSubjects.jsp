<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="com.portal.model.Subject" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    StudentDAO dao = new StudentDAO();
    List<Subject> subjects = dao.getAllSubjects();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Subject Management</title>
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
                        <a class="nav-link" href="adminAttendance.jsp">Attendance</a>
                        <a class="nav-link active" href="adminSubjects.jsp">Subjects</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Subject Management</h2>
                            <a class="button" href="adminSubjectAdd.jsp">+ Add Subject</a>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Code</th>
                                        <th>Subject Name</th>
                                        <th>Semester</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Subject subject : subjects) { %>
                                    <tr>
                                        <td><%= subject.getCode() %></td>
                                        <td><%= subject.getName() %></td>
                                        <td><%= subject.getSemester() %></td>
                                        <td>
                                            <div class="actions">
                                                <a class="button icon" href="adminSubjectAdd.jsp?id=<%= subject.getId() %>">Edit</a>
                                                <a class="button danger" href="DeleteSubjectServlet?id=<%= subject.getId() %>">Delete</a>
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
