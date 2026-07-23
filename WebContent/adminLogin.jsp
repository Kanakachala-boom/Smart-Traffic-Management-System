<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Officer Portal - Login</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
</head>
<body class="dark-theme">
    <div class="login-container">
        <h2>🚓 Secure Portal</h2>
        <% if("invalid".equals(request.getParameter("error"))) { %>
            <div class="alert error">Invalid username or password.</div>
        <% } %>
        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>
            <button type="submit" class="btn-primary">Access Dashboard</button>
        </form>
        <p class="text-center mt-3"><a href="index.jsp" class="text-muted">&larr; Return to Public Home</a></p>
    </div>
</body>
</html>
