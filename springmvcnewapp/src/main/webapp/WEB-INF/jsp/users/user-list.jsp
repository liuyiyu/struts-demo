<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User List - Spring MVC Demo Application</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .layout-container {
            display: flex;
            flex: 1;
        }
        .content {
            flex: 1;
            padding: 30px;
            background-color: #f5f6fa;
        }
        .success-message {
            background-color: #d4edda;
            border-left: 4px solid #28a745;
            color: #155724;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }
        .error-message {
            background-color: #f8d7da;
            border-left: 4px solid #dc3545;
            color: #721c24;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <%@ include file="../layout/header.jsp" %>
    
    <div class="layout-container">
        <%@ include file="../layout/menu.jsp" %>
        
        <div class="content">
            <h2 style="color: #2c3e50; margin-bottom: 20px;">User Management</h2>
            
            <!-- Flash Messages -->
            <c:if test="${not empty message}">
                <div class="success-message">
                    ${message}
                </div>
            </c:if>
            
            <c:if test="${not empty error}">
                <div class="error-message">
                    ${error}
                </div>
            </c:if>
            
            <div style="margin-bottom: 20px;">
                <a href="<c:url value='/users/new' />" style="background-color: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; display: inline-block;">
                    ➕ Add New User
                </a>
            </div>
            
            <c:choose>
                <c:when test="${not empty users}">
                    <div style="overflow-x: auto;">
                        <table style="width: 100%; border-collapse: collapse; background-color: white; box-shadow: 0 2px 4px rgba(0,0,0,0.1); border-radius: 8px; overflow: hidden;">
                            <thead>
                                <tr style="background-color: #2c3e50; color: white;">
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">ID</th>
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">First Name</th>
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">Last Name</th>
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">Email</th>
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">Phone</th>
                                    <th style="padding: 15px; text-align: left; font-weight: 600;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="user" items="${users}">
                                    <tr style="border-bottom: 1px solid #ecf0f1;">
                                        <td style="padding: 15px;">${user.id}</td>
                                        <td style="padding: 15px;">${user.firstName}</td>
                                        <td style="padding: 15px;">${user.lastName}</td>
                                        <td style="padding: 15px;">${user.email}</td>
                                        <td style="padding: 15px;">${user.phone}</td>
                                        <td style="padding: 15px;">
                                            <a href="<c:url value='/users/edit?userId=${user.id}' />" 
                                               style="background-color: #f39c12; color: white; padding: 6px 12px; text-decoration: none; border-radius: 4px; display: inline-block; margin-right: 5px; font-size: 14px;">
                                                ✏️ Edit
                                            </a>
                                            <a href="<c:url value='/users/delete?userId=${user.id}' />" 
                                               style="background-color: #e74c3c; color: white; padding: 6px 12px; text-decoration: none; border-radius: 4px; display: inline-block; font-size: 14px;"
                                               onclick="return confirm('Are you sure you want to delete this user?')">
                                                🗑️ Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <div style="padding: 40px; text-align: center; background-color: #ecf0f1; border-radius: 8px;">
                        <p style="font-size: 18px; color: #7f8c8d; margin-bottom: 15px;">📭 No users found.</p>
                        <a href="<c:url value='/users/new' />" style="color: #3498db; text-decoration: none; font-weight: 600;">
                            Add the first user →
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <%@ include file="../layout/footer.jsp" %>
</body>
</html>
