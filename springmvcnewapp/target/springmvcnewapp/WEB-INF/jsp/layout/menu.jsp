<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<aside style="width: 250px; background-color: #34495e; color: white; padding: 20px; min-height: calc(100vh - 140px);">
    <nav>
        <h3 style="color: #ecf0f1; margin-bottom: 20px; font-size: 18px; border-bottom: 2px solid #3498db; padding-bottom: 10px;">Navigation</h3>
        <ul style="list-style: none;">
            <li style="margin-bottom: 10px;">
                <a href="<c:url value='/'/>" style="color: #ecf0f1; text-decoration: none; display: block; padding: 10px; border-radius: 4px; transition: background-color 0.3s;" 
                     onmouseover="this.style.backgroundColor='#2c3e50'" 
                     onmouseout="this.style.backgroundColor='transparent'">
                    <span style="margin-right: 10px;">🏠</span>Home
                </a>
            </li>
        </ul>
        
        <div style="margin-top: 40px; padding-top: 20px; border-top: 1px solid #2c3e50;">
            <h4 style="color: #bdc3c7; font-size: 14px; margin-bottom: 10px;">About</h4>
            <p style="color: #95a5a6; font-size: 12px; line-height: 1.6;">
                This application demonstrates Spring MVC 5.3 with Apache Tiles layout integration.
            </p>
        </div>
    </nav>
</aside>
