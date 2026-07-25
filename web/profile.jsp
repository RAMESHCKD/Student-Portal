<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="com.portal.model.Student" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"student".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    StudentDAO dao = new StudentDAO();
    Student s = dao.getStudentByEmail(user);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Profile</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <div class="portal-shell">
            <header class="topbar">
                <div class="topbar-inner">
                    <div class="brand-lockup">
                        <div class="portal-logo">B</div>
                        <h1>Student Portal</h1>
                    </div>
                    <div class="user-strip">
                        <span><%= s != null ? s.getName() : user %></span>
                        <a class="logout-link" href="LogoutServlet">Logout</a>
                    </div>
                </div>
            </header>

            <main class="layout">
                <section class="app-card">
                    <nav class="tabs">
                        <a class="nav-link active" href="profile.jsp">Profile</a>
                        <a class="nav-link" href="marks.jsp">Marks</a>
                        <a class="nav-link" href="attendance.jsp">Attendance</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Student Profile</h2>
                        </div>

                        <% if (s != null) { %>
                        <div class="profile-grid">
                            <div class="profile-item">
                                <span>Student ID</span>
                                <strong>S<%= String.format("%03d", s.getId()) %></strong>
                            </div>
                            <div class="profile-item">
                                <span>Full Name</span>
                                <strong><%= s.getName() %></strong>
                            </div>
                            <div class="profile-item">
                                <span>Email</span>
                                <strong><%= s.getEmail() %></strong>
                            </div>
                            <div class="profile-item">
                                <span>Program</span>
                                <strong><%= s.getCourse() %></strong>
                            </div>
                            <div class="profile-item">
                                <span>Current Semester</span>
                                <strong><%= s.getSemester() %></strong>
                            </div>
                            <div class="profile-item">
                                <span>Enrollment Year</span>
                                <strong>2026</strong>
                            </div>
                        </div>
                        <% } else { %>
                            <p class="empty-state">No student data found.</p>
                        <% } %>
                    </div>
                </section>
            </main>
        </div>
    </body>
</html>
