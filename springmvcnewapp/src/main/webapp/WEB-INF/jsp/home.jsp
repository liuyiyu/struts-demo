<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Spring MVC Demo Application</title>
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
    </style>
</head>
<body>
    <%@ include file="layout/header.jsp" %>
    
    <div class="layout-container">
        <%@ include file="layout/menu.jsp" %>
        
        <div class="content">
            <div style="max-width: 800px;">
                <h2 style="color: #2c3e50; margin-bottom: 20px; font-size: 28px;">Welcome to Spring MVC Demo Application</h2>
                
                <div style="background-color: #ecf0f1; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
                    <p style="font-size: 16px; line-height: 1.8; margin-bottom: 15px;">
                        This is a demonstration application built with <strong>Spring MVC 6.1.0</strong> framework, 
                        using <strong>Jakarta EE 10</strong> and <strong>Java 21</strong>.
                    </p>
                    <p style="font-size: 16px; line-height: 1.8;">
                        The application showcases user management functionality with an in-memory H2 database.
                    </p>
                </div>

                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-top: 30px;">
                    <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
                        <h3 style="color: #3498db; margin-bottom: 15px;">📋 Features</h3>
                        <ul style="list-style: none; padding-left: 0;">
                            <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ User Management</li>
                            <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ Spring MVC Framework</li>
                            <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ H2 Database</li>
                            <li style="padding: 8px 0;">✓ JSP Templates</li>
                        </ul>
                    </div>

                    <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
                        <h3 style="color: #e74c3c; margin-bottom: 15px;">🚀 Quick Start</h3>
                        <ul style="list-style: none; padding-left: 0; line-height: 1.8;">
                            <li style="margin-bottom: 10px;">
                                <a href="<c:url value='/users' />" style="color: #3498db; text-decoration: none;">View Users →</a>
                            </li>
                            <li style="margin-bottom: 10px;">
                                <a href="<c:url value='/users/new' />" style="color: #3498db; text-decoration: none;">Add New User →</a>
                            </li>
                        </ul>
                    </div>
                </div>

                <div style="margin-top: 30px; padding: 20px; background-color: #d1ecf1; border-left: 4px solid #0c5460; border-radius: 4px;">
                    <h4 style="color: #0c5460; margin-bottom: 10px;">ℹ️ Database Information</h4>
                    <p style="color: #0c5460; line-height: 1.6;">
                        This application uses an <strong>H2 in-memory database</strong> (jdbc:h2:mem:testdb). 
                        The database is initialized on startup with sample user data. All data will be lost when 
                        the application is shut down.
                    </p>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="layout/footer.jsp" %>
</body>
</html>
