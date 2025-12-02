<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>

<div style="max-width: 800px;">
    <h2 style="color: #2c3e50; margin-bottom: 20px; font-size: 28px;">Welcome to Struts Demo Application</h2>
    
    <div style="background-color: #ecf0f1; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <p style="font-size: 16px; line-height: 1.8; margin-bottom: 15px;">
            This is a demonstration application built with <strong>Apache Struts 2</strong> framework, 
            integrated with <strong>Apache Tiles</strong> for template management.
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
                <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ Apache Tiles Layout</li>
                <li style="padding: 8px 0; border-bottom: 1px solid #ecf0f1;">✓ H2 Database</li>
                <li style="padding: 8px 0;">✓ JSP Templates</li>
            </ul>
        </div>

        <div style="background-color: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
            <h3 style="color: #e74c3c; margin-bottom: 15px;">🚀 Quick Start</h3>
            <ul style="list-style: none; padding-left: 0; line-height: 1.8;">
                <li style="margin-bottom: 10px;">
                    <s:a action="user-list" style="color: #3498db; text-decoration: none;">View Users →</s:a>
                </li>
                <li style="margin-bottom: 10px;">
                    <s:a action="user-form" style="color: #3498db; text-decoration: none;">Add New User →</s:a>
                </li>
            </ul>
        </div>
    </div>

    <div style="margin-top: 30px; padding: 20px; background-color: #fff3cd; border-left: 4px solid #ffc107; border-radius: 4px;">
        <h4 style="color: #856404; margin-bottom: 10px;">ℹ️ About This Demo</h4>
        <p style="color: #856404; line-height: 1.6;">
            This application demonstrates the integration of Apache Tiles with Struts 2, providing a clean 
            separation between layout and content. The menu, header, and footer are reusable components 
            defined in the Tiles configuration.
        </p>
    </div>
</div>
