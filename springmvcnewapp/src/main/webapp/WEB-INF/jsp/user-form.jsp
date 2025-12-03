<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="${formTitle} - Spring MVC Demo" />
</jsp:include>
<jsp:include page="common/menu.jsp" />

<main>
    <h2>${formTitle}</h2>
    
    <form:form modelAttribute="user" action="${pageContext.request.contextPath}/user/save" method="post">
        <form:hidden path="id" />
        
        <div class="form-group">
            <label for="firstName">First Name <span class="required">*</span></label>
            <form:input path="firstName" id="firstName" cssClass="form-control" />
            <form:errors path="firstName" cssClass="error" />
        </div>
        
        <div class="form-group">
            <label for="lastName">Last Name <span class="required">*</span></label>
            <form:input path="lastName" id="lastName" cssClass="form-control" />
            <form:errors path="lastName" cssClass="error" />
        </div>
        
        <div class="form-group">
            <label for="email">Email <span class="required">*</span></label>
            <form:input path="email" id="email" type="email" cssClass="form-control" />
            <form:errors path="email" cssClass="error" />
        </div>
        
        <div class="form-group">
            <label for="phone">Phone</label>
            <form:input path="phone" id="phone" cssClass="form-control" />
            <form:errors path="phone" cssClass="error" />
        </div>
        
        <div class="form-actions">
            <button type="submit" class="button">Save User</button>
            <a href="${pageContext.request.contextPath}/user-list" class="button button-secondary">Cancel</a>
        </div>
    </form:form>
</main>

<jsp:include page="common/footer.jsp" />
