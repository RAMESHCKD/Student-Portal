<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String currentRole = (String) session.getAttribute("role");
    if ("admin".equals(currentRole)) {
        response.sendRedirect("admin.jsp");
        return;
    } else if ("student".equals(currentRole)) {
        response.sendRedirect("profile.jsp");
        return;
    }

    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal Login</title>
        <link rel="stylesheet" href="css/gtu-portal.css">
    </head>
    <body>
        <main class="login-page">
            <section class="login-panel">
                <div class="login-card">
                    <div class="portal-mark">
                        <div class="portal-logo">SP</div>
                        <div>
                            <strong>Student Portal</strong>
                            <span>Sign in to your account</span>
                        </div>
                    </div>

                    <% if (error != null) { %>
                        <div class="alert">Invalid email or password. Please try again.</div>
                    <% } %>

                    <form action="LoginServlet" method="post">
                        <div class="field">
                            <label for="email">Username</label>
                            <input class="input" type="text" id="email" name="email" placeholder="Enter your username" autocomplete="username" required>
                        </div>

                        <div class="field">
                            <label for="password">Password</label>
                            <input class="input" type="password" id="password" name="password" placeholder="Enter your password" autocomplete="current-password" required>
                        </div>

                        <div class="field">
                            <label>Login as</label>
                            <div class="radio-row">
                                <label><input type="radio" name="role" value="student" checked> Student</label>
                                <label><input type="radio" name="role" value="admin"> Admin</label>
                            </div>
                        </div>

                        <button class="button block" type="submit">Sign In</button>
                    </form>
                    <p class="hint">Demo credentials: use your registered email and password</p>
                </div>
            </section>
        </main>
    </body>
</html>
