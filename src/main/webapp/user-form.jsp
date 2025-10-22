<%@ include file="common/header.jsp" %>

<h2>
    <c:choose>
        <c:when test="${user.id != null}">
            Edit User
        </c:when>
        <c:otherwise>
            Add New User
        </c:otherwise>
    </c:choose>
</h2>

<form:form modelAttribute="user" action="${pageContext.request.contextPath}/users" method="post">
    <form:hidden path="id" />
    
    <div class="form-group">
        <label for="firstName">First Name:</label>
        <form:input path="firstName" 
                   placeholder="Enter first name"
                   required="true" 
                   cssClass="form-control" />
        <form:errors path="firstName" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="lastName">Last Name:</label>
        <form:input path="lastName" 
                   placeholder="Enter last name"
                   required="true" 
                   cssClass="form-control" />
        <form:errors path="lastName" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="email">Email:</label>
        <form:input path="email" 
                   type="email"
                   placeholder="Enter email address"
                   required="true" 
                   cssClass="form-control" />
        <form:errors path="email" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="phone">Phone:</label>
        <form:input path="phone" 
                   placeholder="Enter phone number" 
                   cssClass="form-control" />
        <form:errors path="phone" cssClass="error" />
    </div>
    
    <div style="margin-top: 20px;">
        <input type="submit" value="Save User" class="btn" />
        <a href="<c:url value='/users'/>" class="btn" style="background-color: #6c757d; margin-left: 10px;">Cancel</a>
    </div>
</form:form>

<%@ include file="common/footer.jsp" %>