<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="Home - Spring MVC Demo" />
</jsp:include>
<jsp:include page="common/menu.jsp" />

<main>
    <h2>Welcome to Spring MVC Demo Application</h2>
    
    <section>
        <h3>About This Application</h3>
        <p>This is a user management application demonstrating the migration from Apache Struts 2 to Spring MVC framework with Jakarta namespace and Java 21.</p>
    </section>
    
    <section>
        <h3>Features</h3>
        <ul>
            <li>View all users in a structured table format</li>
            <li>Add new users with comprehensive validation</li>
            <li>Edit existing user information</li>
            <li>Delete users with confirmation</li>
            <li>Email uniqueness validation</li>
            <li>H2 in-memory database for data persistence</li>
        </ul>
    </section>
    
    <section>
        <h3>Quick Links</h3>
        <div class="quick-links">
            <a href="${pageContext.request.contextPath}/user-list" class="button">View Users</a>
            <a href="${pageContext.request.contextPath}/user-form" class="button">Add New User</a>
        </div>
    </section>
    
    <section>
        <h3>Database Information</h3>
        <p><strong>Database Type:</strong> H2 In-Memory Database</p>
        <p><strong>Technology Stack:</strong> Spring MVC 6.1, Java 21, Jakarta EE, JSP/JSTL</p>
    </section>
</main>

<jsp:include page="common/footer.jsp" />
