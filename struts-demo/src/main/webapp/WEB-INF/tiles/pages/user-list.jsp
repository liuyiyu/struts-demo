<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>

<h2 style="color: #2c3e50; margin-bottom: 20px;">User Management</h2>

<div style="margin-bottom: 20px;">
    <s:a action="user-form" style="background-color: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; display: inline-block;">
        ➕ Add New User
    </s:a>
</div>

<s:if test="users != null && users.size() > 0">
    <div style="overflow-x: auto;">
        <table style="width: 100%; border-collapse: collapse; background-color: white; box-shadow: 0 2px 4px rgba(0,0,0,0.1); border-radius: 8px; overflow: hidden;">
            <thead>
                <tr style="background-color: #2c3e50; color: white;">
                    <th style="padding: 15px; text-align: left; font-weight: 600;">ID</th>
                    <th style="padding: 15px; text-align: left; font-weight: 600;">First Name</th>
                    <th style="padding: 15px; text-align: left; font-weight: 600;">Last Name</th>
                    <th style="padding: 15px; text-align: left; font-weight: 600;">Email</th>
                    <th style="padding: 15px; text-align: left; font-weight: 600;">Phone</th>
                    <th style="padding: 15px; text-align: left; font-weight: 600;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="users" var="user">
                    <tr style="border-bottom: 1px solid #ecf0f1;">
                        <td style="padding: 15px;"><s:property value="#user.id"/></td>
                        <td style="padding: 15px;"><s:property value="#user.firstName"/></td>
                        <td style="padding: 15px;"><s:property value="#user.lastName"/></td>
                        <td style="padding: 15px;"><s:property value="#user.email"/></td>
                        <td style="padding: 15px;"><s:property value="#user.phone"/></td>
                        <td style="padding: 15px;">
                            <s:a action="editUser" style="background-color: #f39c12; color: white; padding: 6px 12px; text-decoration: none; border-radius: 4px; display: inline-block; margin-right: 5px; font-size: 14px;">
                                <s:param name="userId" value="#user.id"/>
                                ✏️ Edit
                            </s:a>
                            <s:a action="deleteUser" style="background-color: #e74c3c; color: white; padding: 6px 12px; text-decoration: none; border-radius: 4px; display: inline-block; font-size: 14px;"
                                 onclick="return confirm('Are you sure you want to delete this user?')">
                                <s:param name="userId" value="#user.id"/>
                                🗑️ Delete
                            </s:a>
                        </td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
    </div>
</s:if>
<s:else>
    <div style="padding: 40px; text-align: center; background-color: #ecf0f1; border-radius: 8px;">
        <p style="font-size: 18px; color: #7f8c8d; margin-bottom: 15px;">📭 No users found.</p>
        <s:a action="user-form" style="color: #3498db; text-decoration: none; font-weight: 600;">
            Add the first user →
        </s:a>
    </div>
</s:else>
