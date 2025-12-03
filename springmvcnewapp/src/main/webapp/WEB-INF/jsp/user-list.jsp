<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User List - Spring MVC Demo</title>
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
    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        padding-bottom: 1rem;
        border-bottom: 2px solid #007bff;
    }
    .page-header h2 {
        margin: 0;
        color: #333;
    }
    .btn {
        display: inline-block;
        padding: 10px 20px;
        background-color: #28a745;
        color: white;
        text-decoration: none;
        border-radius: 4px;
    }
    .btn:hover {
        background-color: #218838;
    }
    .alert {
        padding: 12px 20px;
        margin-bottom: 1rem;
        border-radius: 4px;
    }
    .alert-success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }
    .alert-error {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }
    .user-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 1rem;
    }
    .user-table th,
    .user-table td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    .user-table th {
        background-color: #f8f9fa;
        font-weight: bold;
        color: #333;
    }
    .user-table tr:hover {
        background-color: #f8f9fa;
    }
    .action-links a {
        margin-right: 10px;
        color: #007bff;
        text-decoration: none;
    }
    .action-links a:hover {
        text-decoration: underline;
    }
    .action-links a.delete {
        color: #dc3545;
    }
    .empty-state {
        text-align: center;
        padding: 3rem;
        color: #666;
    }
    .empty-state p {
        font-size: 1.2rem;
        margin-bottom: 1rem;
    }
</style>

<div class="content">
    <div class="page-header">
        <h2>User List</h2>
        <a href="<c:url value='/users/form' />" class="btn">Add New User</a>
    </div>

    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <c:choose>
        <c:when test="${not empty users}">
            <table class="user-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${users}">
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.firstName}</td>
                            <td>${user.lastName}</td>
                            <td>${user.email}</td>
                            <td>${user.phone}</td>
                            <td class="action-links">
                                <a href="<c:url value='/users/edit/${user.id}' />">Edit</a>
                                <a href="<c:url value='/users/delete/${user.id}' />" 
                                   class="delete" 
                                   onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <p>No users found</p>
                <a href="<c:url value='/users/form' />" class="btn">Add First User</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

    </div> <!-- Close main-container -->
    
    <jsp:include page="/WEB-INF/jsp/layout/footer.jsp" />
</body>
</html>
