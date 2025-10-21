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

<form:form action="${pageContext.request.contextPath}/user/save" method="post" modelAttribute="user">
    <form:hidden path="id" />
    
    <div class="form-group">
        <label for="firstName">First Name *</label>
        <form:input path="firstName" id="firstName" placeholder="Enter first name" required="true" />
        <form:errors path="firstName" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="lastName">Last Name *</label>
        <form:input path="lastName" id="lastName" placeholder="Enter last name" required="true" />
        <form:errors path="lastName" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="email">Email *</label>
        <form:input path="email" id="email" type="email" placeholder="Enter email address" required="true" />
        <form:errors path="email" cssClass="error" />
    </div>
    
    <div class="form-group">
        <label for="phone">Phone</label>
        <form:input path="phone" id="phone" placeholder="Enter phone number" />
        <form:errors path="phone" cssClass="error" />
    </div>
    
    <div style="margin-top: 20px;">
        <button type="submit" class="btn">Save User</button>
        <a href="<c:url value='/user/list'/>" class="btn" style="background-color: #6c757d; margin-left: 10px;">Cancel</a>
    </div>
</form:form>

<%@ include file="common/footer.jsp" %>