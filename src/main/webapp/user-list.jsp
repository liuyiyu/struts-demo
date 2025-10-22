<%@ include file="common/header.jsp" %>

<h2>User Management</h2>

<div style="margin-bottom: 20px;">
    <a href="<c:url value='/users/new'/>" class="btn">Add New User</a>
</div>

<c:choose>
    <c:when test="${users != null && not empty users}">
        <table class="table">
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
                        <td>${user.phone}</td>
                        <td>
                            <a href="<c:url value='/users/${user.id}/edit'/>" 
                               class="btn btn-warning">Edit</a>
                            <form action="<c:url value='/users/${user.id}/delete'/>" method="post" style="display: inline;">
                                <input type="submit" value="Delete" class="btn btn-danger"
                                       onclick="return confirm('Are you sure you want to delete this user?')" />
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:when>
    <c:otherwise>
        <div style="padding: 20px; text-align: center; color: #666;">
            <p>No users found. <a href="<c:url value='/users/new'/>">Add the first user</a>.</p>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="common/footer.jsp" %>