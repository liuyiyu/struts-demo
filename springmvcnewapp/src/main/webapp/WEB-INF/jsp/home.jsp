<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Spring MVC Demo</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f5f5f5;
        }
        .main-container {
            display: flex;
            flex: 1;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/jsp/layout/header.jsp" />
    
    <div class="main-container">
        <jsp:include page="/WEB-INF/jsp/layout/menu.jsp" />

<style>
    .content {
        max-width: 1200px;
        margin: 2rem auto;
        padding: 2rem;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .hero {
        text-align: center;
        padding: 2rem 0;
        border-bottom: 2px solid #007bff;
        margin-bottom: 2rem;
    }
    .hero h2 {
        color: #333;
        font-size: 2rem;
        margin-bottom: 1rem;
    }
    .hero p {
        color: #666;
        font-size: 1.1rem;
    }
    .features {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
        margin: 2rem 0;
    }
    .feature-card {
        padding: 1.5rem;
        border: 1px solid #ddd;
        border-radius: 8px;
        text-align: center;
    }
    .feature-card h3 {
        color: #007bff;
        margin-bottom: 0.5rem;
    }
    .feature-card p {
        color: #666;
    }
    .cta {
        text-align: center;
        margin-top: 2rem;
    }
    .btn {
        display: inline-block;
        padding: 12px 24px;
        background-color: #007bff;
        color: white;
        text-decoration: none;
        border-radius: 4px;
        font-size: 1.1rem;
    }
    .btn:hover {
        background-color: #0056b3;
    }
</style>

<div class="content">
    <div class="hero">
        <h2>Welcome to User Management System</h2>
        <p>A modern Spring MVC application for managing users efficiently</p>
    </div>

    <div class="features">
        <div class="feature-card">
            <h3>View Users</h3>
            <p>Browse through all registered users in a clean, organized list</p>
        </div>
        <div class="feature-card">
            <h3>Add Users</h3>
            <p>Quickly create new user accounts with validation</p>
        </div>
        <div class="feature-card">
            <h3>Edit Users</h3>
            <p>Update user information easily and securely</p>
        </div>
        <div class="feature-card">
            <h3>Delete Users</h3>
            <p>Remove user accounts when necessary</p>
        </div>
    </div>

    <div class="cta">
        <a href="<c:url value='/users/list' />" class="btn">View All Users</a>
    </div>
</div>

    </div> <!-- Close main-container -->
    
    <jsp:include page="/WEB-INF/jsp/layout/footer.jsp" />
</body>
</html>
