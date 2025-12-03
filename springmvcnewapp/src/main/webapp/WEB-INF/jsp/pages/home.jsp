<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div style="max-width: 800px;">
    <h2 style="color: #2c3e50; margin-bottom: 20px; font-size: 28px;">Welcome to Spring MVC Demo Application</h2>
    
    <div style="background-color: #ecf0f1; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <p style="font-size: 16px; line-height: 1.8; margin-bottom: 15px;">
            This is a demonstration application built with <strong>Spring MVC 5.3</strong> framework, 
            integrated with <strong>Apache Tiles</strong> for template management.
        </p>
        <p style="font-size: 16px; line-height: 1.8;">
            This application demonstrates the migration from Apache Struts 2 to Spring MVC.
        </p>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-top: 30px;">
        <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
            <h3 style="color: #3498db; margin-bottom: 15px;">📋 Features</h3>
            <ul style="list-style: none; padding-left: 0;">
                <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ Spring MVC 5.3</li>
                <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ Apache Tiles Layout</li>
                <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ Java 21</li>
                <li style="padding: 8px 0;">✓ JSP Templates</li>
            </ul>
        </div>

        <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
            <h3 style="color: #e74c3c; margin-bottom: 15px;">🚀 Quick Start</h3>
            <ul style="list-style: none; padding-left: 0; line-height: 1.8;">
                <li style="padding: 5px 0;">1. Click <strong>Home</strong> in the menu</li>
                <li style="padding: 5px 0;">2. Explore the layout</li>
                <li style="padding: 5px 0;">3. Check the Tiles integration</li>
            </ul>
        </div>

        <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
            <h3 style="color: #27ae60; margin-bottom: 15px;">🛠️ Tech Stack</h3>
            <ul style="list-style: none; padding-left: 0; line-height: 1.8; font-size: 14px;">
                <li style="padding: 5px 0;"><strong>Framework:</strong> Spring MVC 5.3.30</li>
                <li style="padding: 5px 0;"><strong>Layout:</strong> Apache Tiles 3.0.8</li>
                <li style="padding: 5px 0;"><strong>View:</strong> JSP + JSTL</li>
                <li style="padding: 5px 0;"><strong>Build:</strong> Maven</li>
            </ul>
        </div>
    </div>
</div>
