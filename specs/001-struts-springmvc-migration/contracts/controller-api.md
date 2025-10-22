# Spring MVC Controller Contracts

**Date**: October 21, 2025  
**Feature**: Struts to Spring MVC Migration

This document defines the controller contracts that replace Struts Action mappings with Spring MVC @RequestMapping patterns.

## IndexController

**Purpose**: Handles home page requests

### Endpoints

#### GET /
**Description**: Display application home page  
**Struts Equivalent**: `index.action`  
**Method**: `@RequestMapping(value = "/", method = RequestMethod.GET)`  
**Parameters**: None  
**Returns**: `String` - view name "index"  
**Model Attributes**: None  

```java
@RequestMapping(value = "/", method = RequestMethod.GET)
public String index() {
    return "index";
}
```

## UserController

**Purpose**: Handles all user management operations (CRUD)

### Endpoints

#### GET /users
**Description**: Display list of all users  
**Struts Equivalent**: `userList.action`  
**Method**: `@RequestMapping(value = "/users", method = RequestMethod.GET)`  
**Parameters**: None  
**Returns**: `String` - view name "user-list"  
**Model Attributes**: 
- `users: List<User>` - list of all users

```java
@RequestMapping(value = "/users", method = RequestMethod.GET)
public String listUsers(Model model) {
    List<User> users = userService.getAllUsers();
    model.addAttribute("users", users);
    return "user-list";
}
```

#### GET /users/new
**Description**: Display form for creating new user  
**Struts Equivalent**: `userForm.action`  
**Method**: `@RequestMapping(value = "/users/new", method = RequestMethod.GET)`  
**Parameters**: None  
**Returns**: `String` - view name "user-form"  
**Model Attributes**: 
- `user: User` - empty user object for form binding

```java
@RequestMapping(value = "/users/new", method = RequestMethod.GET)
public String showNewUserForm(Model model) {
    model.addAttribute("user", new User());
    return "user-form";
}
```

#### GET /users/{id}/edit
**Description**: Display form for editing existing user  
**Struts Equivalent**: `editUser.action?userId={id}`  
**Method**: `@RequestMapping(value = "/users/{id}/edit", method = RequestMethod.GET)`  
**Parameters**: 
- `@PathVariable Long id` - user ID to edit  
**Returns**: `String` - view name "user-form" or error redirect  
**Model Attributes**: 
- `user: User` - populated user object for editing

```java
@RequestMapping(value = "/users/{id}/edit", method = RequestMethod.GET)
public String showEditUserForm(@PathVariable Long id, Model model) {
    User user = userService.getUserById(id);
    if (user == null) {
        return "redirect:/users";
    }
    model.addAttribute("user", user);
    return "user-form";
}
```

#### POST /users
**Description**: Save user (create or update)  
**Struts Equivalent**: `saveUser.action`  
**Method**: `@RequestMapping(value = "/users", method = RequestMethod.POST)`  
**Parameters**: 
- `@ModelAttribute User user` - form-bound user object
- `BindingResult bindingResult` - validation results
**Returns**: `String` - redirect to user list or back to form  
**Model Attributes**: 
- `user: User` - user object with validation errors (if any)

```java
@RequestMapping(value = "/users", method = RequestMethod.POST)
public String saveUser(@ModelAttribute("user") User user, 
                      BindingResult bindingResult, 
                      Model model) {
    // Validation logic
    if (hasErrors) {
        return "user-form";
    }
    
    userService.saveUser(user);
    return "redirect:/users";
}
```

#### POST /users/{id}/delete
**Description**: Delete user by ID  
**Struts Equivalent**: `deleteUser.action?userId={id}`  
**Method**: `@RequestMapping(value = "/users/{id}/delete", method = RequestMethod.POST)`  
**Parameters**: 
- `@PathVariable Long id` - user ID to delete  
**Returns**: `String` - redirect to user list  

```java
@RequestMapping(value = "/users/{id}/delete", method = RequestMethod.POST)
public String deleteUser(@PathVariable Long id) {
    userService.deleteUser(id);
    return "redirect:/users";
}
```

## Error Handling Contracts

### Validation Errors
**Mechanism**: Spring BindingResult + form:errors tags in JSP  
**Behavior**: Display field-specific error messages inline with form fields  
**Equivalent**: Struts field error display functionality  

### General Errors  
**Mechanism**: Model attribute "error" + conditional display in JSP  
**Behavior**: Display general error messages at top of forms  
**Equivalent**: Struts action error display functionality  

## View Resolution Contract

**ViewResolver**: InternalResourceViewResolver  
**Prefix**: `/WEB-INF/views/` (or root webapp for current structure)  
**Suffix**: `.jsp`  
**Example**: Controller returns "user-list" → resolves to `/WEB-INF/views/user-list.jsp`

## Form Binding Contract

**Command Object**: User entity bound directly to form fields  
**Binding**: Spring's automatic form binding replaces Struts property population  
**Validation**: Custom validation in controller + BindingResult error handling  
**Error Display**: Spring form:errors tags replace Struts field error tags