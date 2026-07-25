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

    String id = request.getParameter("id");
    String code = "";
    String name = "";
    String semester = "";
    if (id != null && !id.trim().isEmpty()) {
        Connection con = DBConnection.getConnection();
        new StudentDAO().ensureSubjectSchema(con);
        PreparedStatement ps = con.prepareStatement("SELECT * FROM subjects WHERE id=?");
        ps.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            code = rs.getString("code");
            name = rs.getString("name");
            semester = rs.getString("semester");
        }
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Subject</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <main class="modal-page">
            <section class="modal-card">
                <div class="modal-head">
                    <h2><%= id == null ? "Add Subject" : "Edit Subject" %></h2>
                    <a class="close" href="adminSubjects.jsp">&times;</a>
                </div>
                <form action="AddSubjectServlet" method="post">
                    <% if (id != null) { %>
                        <input type="hidden" name="id" value="<%= id %>">
                    <% } %>
                    <div class="field">
                        <label for="code">Subject Code</label>
                        <input class="input" id="code" name="code" value="<%= code %>" placeholder="e.g., CS301" required>
                    </div>
                    <div class="field">
                        <label for="name">Subject Name</label>
                        <input class="input" id="name" name="name" value="<%= name %>" placeholder="e.g., Data Structures" required>
                    </div>
                    <div class="field">
                        <label for="semester">Semester</label>
                        <select class="select" id="semester" name="semester" required>
                            <option value="">Select Semester</option>
                            <% for (int i = 1; i <= 8; i++) {
                                String sem = "Semester " + i; %>
                                <option value="<%= sem %>" <%= sem.equals(semester) ? "selected" : "" %>><%= sem %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="grid">
                        <a class="button secondary" href="adminSubjects.jsp">Cancel</a>
                        <button class="button" type="submit">Save</button>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>
