<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="User List - Spring MVC Demo" />
</jsp:include>
<jsp:include page="common/menu.jsp" />

<main>
    <h2>User List</h2>
    
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">
            ${successMessage}
        </div>
    </c:if>
    
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">
            ${errorMessage}
        </div>
    </c:if>
    
    <div class="actions">
        <a href="${pageContext.request.contextPath}/user-form" class="button">Add New User</a>
    </div>
    
    <c:choose>
        <c:when test="${empty users}">
            <p class="empty-state">No users found. Add your first user!</p>
        </c:when>
        <c:otherwise>
            <table>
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
                    <c:forEach items="${users}" var="user">
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.firstName}</td>
                            <td>${user.lastName}</td>
                            <td>${user.email}</td>
                            <td>${user.phone != null ? user.phone : ''}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/user-form?id=${user.id}" class="button-small">Edit</a>
                                <a href="${pageContext.request.contextPath}/user/delete?id=${user.id}" 
                                   class="button-small button-danger" 
                                   onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</main>

<jsp:include page="common/footer.jsp" />
