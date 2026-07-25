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
    String exam = request.getParameter("exam");
    if (exam == null || exam.trim().isEmpty()) {
        exam = "All";
    }

    StudentDAO dao = new StudentDAO();
    Student s = dao.getStudentByEmail(user);
    List<String> semesters = s != null ? dao.getMarksSemestersByStudentId(s.getId()) : new ArrayList<String>();
    if ((semester == null || semester.trim().isEmpty()) && !semesters.isEmpty()) {
        semester = semesters.get(0);
    }
    List<Marks> marks = s != null ? dao.getMarksSummaryByStudentId(s.getId(), semester, subjectFilter) : new ArrayList<Marks>();
    List<Subject> subjects = dao.getAllSubjects();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Marks</title>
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
                        <a class="nav-link active" href="marks.jsp">Marks</a>
                        <a class="nav-link" href="attendance.jsp">Attendance</a>
                    </nav>

                    <div class="content">
                        <div class="page-head">
                            <h2>Marks</h2>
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
                                <select class="select" name="exam">
                                    <option value="All" <%= "All".equals(exam) ? "selected" : "" %>>All Exams</option>
                                    <option value="Mid" <%= "Mid".equals(exam) ? "selected" : "" %>>Mid Term</option>
                                    <option value="Final" <%= "Final".equals(exam) ? "selected" : "" %>>Final Exam</option>
                                </select>
                                <button class="button" type="submit">View</button>
                            </form>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Subject</th>
                                        <th>Mid Term (50)</th>
                                        <th>Final Exam (100)</th>
                                        <th>Total (150)</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Marks m : marks) {
                                        int mid = "Final".equals(exam) ? 0 : m.getMidTerm();
                                        int finalMarks = "Mid".equals(exam) ? 0 : m.getFinalExam();
                                    %>
                                    <tr>
                                        <td><%= m.getSubject() %></td>
                                        <td><%= mid %></td>
                                        <td><%= finalMarks %></td>
                                        <td><strong><%= mid + finalMarks %></strong></td>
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
