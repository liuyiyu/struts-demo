<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<aside style="width: 250px; background-color: #34495e; color: white; padding: 20px; min-height: calc(100vh - 140px);">
    <nav>
        <h3 style="color: #ecf0f1; margin-bottom: 20px; font-size: 18px; border-bottom: 2px solid #3498db; padding-bottom: 10px;">Navigation</h3>
        <ul style="list-style: none;">
            <li style="margin-bottom: 10px;">
                <a href="<c:url value='/' />" style="color: #ecf0f1; text-decoration: none; display: block; padding: 10px; border-radius: 4px; transition: background-color 0.3s;" 
                     onmouseover="this.style.backgroundColor='#2c3e50'" 
                     onmouseout="this.style.backgroundColor='transparent'">
                    <span style="margin-right: 10px;">🏠</span>Home
                </a>
            </li>
            <li style="margin-bottom: 10px;">
                <a href="<c:url value='/users' />" style="color: #ecf0f1; text-decoration: none; display: block; padding: 10px; border-radius: 4px; transition: background-color 0.3s;" 
                     onmouseover="this.style.backgroundColor='#2c3e50'" 
                     onmouseout="this.style.backgroundColor='transparent'">
                    <span style="margin-right: 10px;">👥</span>User List
                </a>
            </li>
            <li style="margin-bottom: 10px;">
                <a href="<c:url value='/users/new' />" style="color: #ecf0f1; text-decoration: none; display: block; padding: 10px; border-radius: 4px; transition: background-color 0.3s;" 
                     onmouseover="this.style.backgroundColor='#2c3e50'" 
                     onmouseout="this.style.backgroundColor='transparent'">
                    <span style="margin-right: 10px;">➕</span>Add User
                </a>
            </li>
        </ul>
        
        <div style="margin-top: 40px; padding-top: 20px; border-top: 1px solid #2c3e50;">
            <h4 style="color: #ecf0f1; margin-bottom: 15px; font-size: 14px;">Quick Info</h4>
            <div style="font-size: 12px; color: #bdc3c7; line-height: 1.8;">
                <p><strong>Framework:</strong> Spring MVC 6.1.0</p>
                <p><strong>Java:</strong> Java 21</p>
                <p><strong>Database:</strong> H2 (In-Memory)</p>
            </div>
        </div>
    </nav>
</aside>
