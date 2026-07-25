<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Student</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <main class="modal-page">
            <section class="modal-card">
                <div class="modal-head">
                    <h2>Add Student</h2>
                    <a class="close" href="admin.jsp">&times;</a>
                </div>
                <form action="AddStudentServlet" method="post">
                    <div class="field">
                        <label for="name">Full Name</label>
                        <input class="input" id="name" name="name" placeholder="e.g., John Smith" required>
                    </div>
                    <div class="field">
                        <label for="email">Email</label>
                        <input class="input" id="email" name="email" placeholder="e.g., john@university.edu" required>
                    </div>
                    <div class="field">
                        <label for="password">Password</label>
                        <input class="input" id="password" name="password" placeholder="Create password" required>
                    </div>
                    <div class="field">
                        <label for="course">Program</label>
                        <input class="input" id="course" name="course" placeholder="e.g., Computer Science" required>
                    </div>
                    <div class="field">
                        <label for="semester">Semester</label>
                        <select class="select" id="semester" name="semester" required>
                            <% for (int i = 1; i <= 8; i++) { %>
                                <option value="Semester <%= i %>">Semester <%= i %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="grid">
                        <a class="button secondary" href="admin.jsp">Cancel</a>
                        <button class="button" type="submit">Save</button>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>
