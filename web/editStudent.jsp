<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.portal.dao.StudentDAO" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.portal.util.DBConnection" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    Connection con = DBConnection.getConnection();
    new StudentDAO().ensureStudentSchema(con);
    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    boolean found = rs.next();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Edit Student</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <main class="modal-page">
            <section class="modal-card">
                <div class="modal-head">
                    <h2>Edit Student</h2>
                    <a class="close" href="admin.jsp">&times;</a>
                </div>
                <% if (found) { %>
                <form action="UpdateStudentServlet" method="post">
                    <input type="hidden" name="id" value="<%= id %>">
                    <div class="field">
                        <label for="name">Full Name</label>
                        <input class="input" id="name" name="name" value="<%= rs.getString("name") %>" required>
                    </div>
                    <div class="field">
                        <label for="email">Email</label>
                        <input class="input" id="email" name="email" value="<%= rs.getString("email") %>" required>
                    </div>
                    <div class="field">
                        <label for="course">Program</label>
                        <input class="input" id="course" name="course" value="<%= rs.getString("course") %>" required>
                    </div>
                    <div class="field">
                        <label for="semester">Semester</label>
                        <select class="select" id="semester" name="semester" required>
                            <% for (int i = 1; i <= 8; i++) {
                                String sem = "Semester " + i; %>
                                <option value="<%= sem %>" <%= sem.equals(rs.getString("semester")) ? "selected" : "" %>><%= sem %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="grid">
                        <a class="button secondary" href="admin.jsp">Cancel</a>
                        <button class="button" type="submit">Save</button>
                    </div>
                </form>
                <% } else { %>
                    <p class="empty-state">Student record not found.</p>
                <% } %>
            </section>
        </main>
    </body>
</html>
