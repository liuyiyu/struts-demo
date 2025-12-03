<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>

<h2 style="color: #2c3e50; margin-bottom: 20px;">
    <s:if test="user.id != null">
        ✏️ Edit User
    </s:if>
    <s:else>
        ➕ Add New User
    </s:else>
</h2>

<div style="background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); max-width: 600px;">
    <s:form action="saveUser" method="post">
        <s:hidden name="user.id" value="%{user.id}" />
        
        <div style="margin-bottom: 20px;">
            <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                First Name <span style="color: #e74c3c;">*</span>
            </label>
            <s:textfield name="user.firstName" 
                         value="%{user.firstName}" 
                         placeholder="Enter first name"
                         required="true"
                         cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
            <s:fielderror fieldName="user.firstName" cssStyle="color: #e74c3c; font-size: 12px; margin-top: 5px; display: block;" />
        </div>
        
        <div style="margin-bottom: 20px;">
            <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                Last Name <span style="color: #e74c3c;">*</span>
            </label>
            <s:textfield name="user.lastName" 
                         value="%{user.lastName}" 
                         placeholder="Enter last name"
                         required="true"
                         cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
            <s:fielderror fieldName="user.lastName" cssStyle="color: #e74c3c; font-size: 12px; margin-top: 5px; display: block;" />
        </div>
        
        <div style="margin-bottom: 20px;">
            <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                Email <span style="color: #e74c3c;">*</span>
            </label>
            <s:textfield name="user.email" 
                         value="%{user.email}" 
                         placeholder="Enter email address"
                         type="email"
                         required="true"
                         cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
            <s:fielderror fieldName="user.email" cssStyle="color: #e74c3c; font-size: 12px; margin-top: 5px; display: block;" />
        </div>
        
        <div style="margin-bottom: 20px;">
            <label style="display: block; margin-bottom: 8px; font-weight: 600; color: #2c3e50;">
                Phone
            </label>
            <s:textfield name="user.phone" 
                         value="%{user.phone}" 
                         placeholder="Enter phone number"
                         cssStyle="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;" />
            <s:fielderror fieldName="user.phone" cssStyle="color: #e74c3c; font-size: 12px; margin-top: 5px; display: block;" />
        </div>
        
        <div style="margin-top: 30px; display: flex; gap: 10px;">
            <s:submit value="💾 Save User" 
                      cssStyle="background-color: #27ae60; color: white; padding: 12px 24px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: 600;" />
            <s:a action="user-list" 
                 cssStyle="background-color: #95a5a6; color: white; padding: 12px 24px; text-decoration: none; border-radius: 4px; display: inline-block; font-size: 16px; font-weight: 600;">
                ❌ Cancel
            </s:a>
        </div>
    </s:form>
</div>
