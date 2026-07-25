<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="com.portal.model.*" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"student".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    String semester = request.getParameter("semester");
    String subjectFilter = request.getParameter("subject");

    StudentDAO dao = new StudentDAO();
    Student s = dao.getStudentByEmail(user);
    List<String> semesters = s != null ? dao.getAttendanceSemestersByStudentId(s.getId()) : new ArrayList<String>();
    if ((semester == null || semester.trim().isEmpty()) && !semesters.isEmpty()) {
        semester = semesters.get(0);
    }
    List<Attendance> attendance = s != null ? dao.getAttendanceListByStudentId(s.getId(), semester) : new ArrayList<Attendance>();
    List<Subject> subjects = dao.getAllSubjects();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Attendance</title>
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
                        <a class="nav-link" href="profile.jsp">Profile</a>
                        <a class="nav-link" href="marks.jsp">Marks</a>
                        <a class="nav-link active" href="attendance.jsp">Attendance</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Attendance</h2>
                            <form class="filter-bar" method="get">
                                <select class="select" name="semester">
                                    <% if (semesters.isEmpty()) { %>
                                        <option value="">Semester</option>
                                    <% } else {
                                        for (String sem : semesters) { %>
                                            <option value="<%= sem %>" <%= sem.equals(semester) ? "selected" : "" %>><%= sem %></option>
                                    <%  }
                                    } %>
                                </select>
                                <select class="select" name="subject">
                                    <option value="">All Subjects</option>
                                    <% for (Subject sub : subjects) { %>
                                        <option value="<%= sub.getName() %>" <%= sub.getName().equals(subjectFilter) ? "selected" : "" %>><%= sub.getName() %></option>
                                    <% } %>
                                </select>
                                <button class="button" type="submit">View</button>
                            </form>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Subject</th>
                                        <th>Present</th>
                                        <th>Total Classes</th>
                                        <th>Percentage</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Attendance a : attendance) {
                                        if (subjectFilter != null && !subjectFilter.trim().isEmpty() && !subjectFilter.equals(a.getSubject())) {
                                            continue;
                                        }
                                        double percent = a.getPercentage();
                                        boolean excellent = percent >= 90;
                                    %>
                                    <tr>
                                        <td><%= a.getSubject() %></td>
                                        <td><%= a.getAttended() %></td>
                                        <td><%= a.getTotalClasses() %></td>
                                        <td><%= String.format("%.0f", percent) %>%</td>
                                        <td><span class="badge <%= excellent ? "excellent" : "good" %>"><%= excellent ? "Excellent" : "Good" %></span></td>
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
