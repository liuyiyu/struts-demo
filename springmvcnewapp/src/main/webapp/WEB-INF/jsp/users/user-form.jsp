<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Form - Spring MVC Demo Application</title>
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
        .error {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }
    </style>
</head>
<body>
    <%@ include file="../layout/header.jsp" %>
    
    <div class="layout-container">
        <%@ include file="../layout/menu.jsp" %>
        
        <div class="content">
            <h2 style="color: #2c3e50; margin-bottom: 20px;">
                <c:choose>
                    <c:when test="${user.id != null}">
                        ✏️ Edit User
                    </c:when>
                    <c:otherwise>
                        ➕ Add New User
                    </c:otherwise>
                </c:choose>
            </h2>
            
            <div style="background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); max-width: 600px;">
                <form:form action="${pageContext.request.contextPath}/users" method="post" modelAttribute="user">
                    <form:hidden path="id" />
                    
                    <div style="margin-bottom: 20px;">
                        <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                            First Name <span style="color: #e74c3c;">*</span>
                        </label>
                        <form:input path="firstName" 
                                    placeholder="Enter first name"
                                    cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
                        <form:errors path="firstName" cssClass="error" />
                    </div>
                    
                    <div style="margin-bottom: 20px;">
                        <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                            Last Name <span style="color: #e74c3c;">*</span>
                        </label>
                        <form:input path="lastName" 
                                    placeholder="Enter last name"
                                    cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
                        <form:errors path="lastName" cssClass="error" />
                    </div>
                    
                    <div style="margin-bottom: 20px;">
                        <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                            Email <span style="color: #e74c3c;">*</span>
                        </label>
                        <form:input path="email" 
                                    type="email"
                                    placeholder="Enter email address"
                                    cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
                        <form:errors path="email" cssClass="error" />
                    </div>
                    
                    <div style="margin-bottom: 20px;">
                        <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                            Phone
                        </label>
                        <form:input path="phone" 
                                    placeholder="Enter phone number"
                                    cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
                        <form:errors path="phone" cssClass="error" />
                    </div>
                    
                    <div style="margin-top: 30px; display: flex; gap: 10px;">
                        <button type="submit" 
                                style="background-color: #27ae60; color: white; padding: 12px 24px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: 600;">
                            💾 Save User
                        </button>
                        <a href="<c:url value='/users' />" 
                           style="background-color: #95a5a6; color: white; padding: 12px 24px; text-decoration: none; border-radius: 4px; display: inline-block; font-size: 16px; font-weight: 600;">
                            ❌ Cancel
                        </a>
                    </div>
                </form:form>
            </div>
        </div>
    </div>
    
    <%@ include file="../layout/footer.jsp" %>
</body>
</html>
