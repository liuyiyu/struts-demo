<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Form - Spring MVC Demo</title>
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
        max-width: 800px;
        margin: 2rem auto;
        padding: 2rem;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .page-header {
        margin-bottom: 2rem;
        padding-bottom: 1rem;
        border-bottom: 2px solid #007bff;
    }
    .page-header h2 {
        margin: 0;
        color: #333;
    }
    .form-group {
        margin-bottom: 1.5rem;
    }
    .form-group label {
        display: block;
        margin-bottom: 0.5rem;
        color: #333;
        font-weight: bold;
    }
    .form-group input {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        font-size: 1rem;
        box-sizing: border-box;
    }
    .form-group input:focus {
        outline: none;
        border-color: #007bff;
    }
    .error {
        color: #dc3545;
        font-size: 0.875rem;
        margin-top: 0.25rem;
    }
    .form-group input.error-field {
        border-color: #dc3545;
    }
    .form-actions {
        display: flex;
        gap: 1rem;
        margin-top: 2rem;
    }
    .btn {
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 1rem;
        text-decoration: none;
        display: inline-block;
    }
    .btn-primary {
        background-color: #007bff;
        color: white;
    }
    .btn-primary:hover {
        background-color: #0056b3;
    }
    .btn-secondary {
        background-color: #6c757d;
        color: white;
    }
    .btn-secondary:hover {
        background-color: #5a6268;
    }
</style>

<div class="content">
    <div class="page-header">
        <h2><c:choose><c:when test="${user.id == null}">Add New User</c:when><c:otherwise>Edit User</c:otherwise></c:choose></h2>
    </div>

    <form:form method="post" action="${pageContext.request.contextPath}/users/save" modelAttribute="user">
        <form:hidden path="id" />
        
        <div class="form-group">
            <label for="firstName">First Name: <span class="error">*</span></label>
            <form:input path="firstName" id="firstName" cssClass="${not empty errors.firstName ? 'error-field' : ''}" />
            <form:errors path="firstName" cssClass="error" />
        </div>

        <div class="form-group">
            <label for="lastName">Last Name: <span class="error">*</span></label>
            <form:input path="lastName" id="lastName" cssClass="${not empty errors.lastName ? 'error-field' : ''}" />
            <form:errors path="lastName" cssClass="error" />
        </div>

        <div class="form-group">
            <label for="email">Email: <span class="error">*</span></label>
            <form:input path="email" type="email" id="email" cssClass="${not empty errors.email ? 'error-field' : ''}" />
            <form:errors path="email" cssClass="error" />
        </div>

        <div class="form-group">
            <label for="phone">Phone:</label>
            <form:input path="phone" id="phone" cssClass="${not empty errors.phone ? 'error-field' : ''}" />
            <form:errors path="phone" cssClass="error" />
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">Save</button>
            <a href="<c:url value='/users/list' />" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>

    </div> <!-- Close main-container -->
    
    <jsp:include page="/WEB-INF/jsp/layout/footer.jsp" />
</body>
</html>
