<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login — Library Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-page">
<div class="login-box">
    <div class="login-logo">
        <div class="login-logo-icon">📚</div>
        <h1>Library System</h1>
        <p>Universiti Malaysia Terengganu</p>
    </div>

    <c:if test="${not empty error}">
        <div class="alert-error">⚠️ ${error}</div>
    </c:if>

    <form class="login-form" method="post" action="LoginServlet">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter username" required autofocus>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>
        </div>
        <button type="submit" class="login-btn">🔐 Sign In to Dashboard</button>
    </form>

    <div class="login-footer">© 2025 UMT Library Management System</div>
</div>
</body>
</html>