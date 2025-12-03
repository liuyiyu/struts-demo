# Spring MVC Controller Contracts

**Feature**: Struts to Spring MVC Migration  
**Date**: 2025-12-03

---

## Overview

This document defines the controller endpoints for the Spring MVC user management application. These endpoints replace the Struts actions from the legacy application.

---

## HomeController

**Base Path**: `/`

### Endpoint: Display Home Page

**URL**: `/` or `/home`  
**HTTP Method**: GET  
**Handler**: `HomeController.home()`  
**Purpose**: Display application home page

**Request Parameters**: None

**Response**:
- **View**: `home.jsp`
- **Model Attributes**: None required (static content)

**Example**:
```
GET http://localhost:8080/
GET http://localhost:8080/home
```

**Status Codes**:
- 200 OK: Home page rendered successfully

---

## UserController

**Base Path**: `/user`

### Endpoint: List All Users

**URL**: `/user-list`  
**HTTP Method**: GET  
**Handler**: `UserController.listUsers(Model model)`  
**Purpose**: Display all users in a table

**Request Parameters**: None

**Response**:
- **View**: `user-list.jsp`
- **Model Attributes**:
  - `users` (List<User>): All users ordered by ID ascending
  - `successMessage` (String, optional): Flash attribute for success feedback
  - `errorMessage` (String, optional): Flash attribute for error feedback

**Example**:
```
GET http://localhost:8080/user-list
```

**Status Codes**:
- 200 OK: User list rendered successfully

---

### Endpoint: Show New User Form

**URL**: `/user-form`  
**HTTP Method**: GET  
**Handler**: `UserController.showForm(Model model)`  
**Purpose**: Display empty form to create new user

**Request Parameters**: None

**Response**:
- **View**: `user-form.jsp`
- **Model Attributes**:
  - `user` (User): Empty user object for form binding
  - `formTitle` (String): "Add New User"

**Example**:
```
GET http://localhost:8080/user-form
```

**Status Codes**:
- 200 OK: Form rendered successfully

---

### Endpoint: Show Edit User Form

**URL**: `/user-form?id={id}`  
**HTTP Method**: GET  
**Handler**: `UserController.editUser(@RequestParam Long id, Model model)`  
**Purpose**: Display form pre-filled with existing user data

**Request Parameters**:
- `id` (Long, required): User ID to edit

**Response**:
- **View**: `user-form.jsp`
- **Model Attributes**:
  - `user` (User): User object with data from database
  - `formTitle` (String): "Edit User"

**Example**:
```
GET http://localhost:8080/user-form?id=1
```

**Status Codes**:
- 200 OK: Form rendered with user data
- 404 Not Found: User ID does not exist (redirect to user-list with error)

**Error Handling**:
- If user not found, redirect to `/user-list` with error flash message

---

### Endpoint: Save User (Create or Update)

**URL**: `/user/save`  
**HTTP Method**: POST  
**Handler**: `UserController.saveUser(@Valid @ModelAttribute User user, BindingResult result, RedirectAttributes redirectAttributes, Model model)`  
**Purpose**: Create new user or update existing user

**Request Parameters** (Form Data):
- `id` (Long, optional): Present for update, absent for create
- `firstName` (String, required): User's first name
- `lastName` (String, required): User's last name
- `email` (String, required): User's email address
- `phone` (String, optional): User's phone number

**Validation**:
- **Field-level**: Jakarta Bean Validation (`@NotBlank`, `@Email`, `@Size`)
- **Business rule**: Email uniqueness (checked in service layer)

**Response - Success**:
- **Action**: Redirect to `/user-list` (Post-Redirect-Get pattern)
- **Flash Attributes**:
  - `successMessage`: "User saved successfully" or "User updated successfully"

**Response - Validation Failure**:
- **View**: `user-form.jsp` (re-display form with errors)
- **Model Attributes**:
  - `user` (User): User object with submitted data (preserved)
  - `formTitle` (String): "Add New User" or "Edit User"
  - Field errors displayed via `<form:errors>` tag

**Example - Create**:
```
POST http://localhost:8080/user/save
Content-Type: application/x-www-form-urlencoded

firstName=Alice&lastName=Williams&email=alice@example.com&phone=555-0104
```

**Example - Update**:
```
POST http://localhost:8080/user/save
Content-Type: application/x-www-form-urlencoded

id=1&firstName=John&lastName=Doe&email=john.doe@example.com&phone=555-9999
```

**Status Codes**:
- 302 Found: Redirect to user-list (success)
- 200 OK: Form re-displayed with validation errors

**Error Scenarios**:
1. **Missing required field**: Display error next to field
2. **Invalid email format**: Display error "Invalid email format"
3. **Duplicate email**: Display error "Email already exists"
4. **Database error**: Log exception, display generic error message

---

### Endpoint: Delete User

**URL**: `/user/delete?id={id}`  
**HTTP Method**: GET  
**Handler**: `UserController.deleteUser(@RequestParam Long id, RedirectAttributes redirectAttributes)`  
**Purpose**: Delete user by ID

**Request Parameters**:
- `id` (Long, required): User ID to delete

**Response**:
- **Action**: Redirect to `/user-list`
- **Flash Attributes**:
  - `successMessage`: "User deleted successfully"
  - `errorMessage`: "User not found" (if ID invalid)

**Example**:
```
GET http://localhost:8080/user/delete?id=1
```

**Status Codes**:
- 302 Found: Redirect to user-list

**Client-Side Behavior**:
- JavaScript confirmation dialog before request: "Are you sure you want to delete this user?"
- If user cancels, no request sent
- If user confirms, DELETE request triggered

---

## Summary of Endpoints

| URL | Method | Controller Method | Purpose |
|-----|--------|------------------|---------|
| / | GET | HomeController.home() | Display home page |
| /home | GET | HomeController.home() | Display home page |
| /user-list | GET | UserController.listUsers() | Display all users |
| /user-form | GET | UserController.showForm() | New user form |
| /user-form?id={id} | GET | UserController.editUser() | Edit user form |
| /user/save | POST | UserController.saveUser() | Create/update user |
| /user/delete?id={id} | GET | UserController.deleteUser() | Delete user |

---

## Controller Annotations

### HomeController
```java
@Controller
public class HomeController {
    
    @GetMapping({"/", "/home"})
    public String home() {
        return "home";
    }
}
```

### UserController
```java
@Controller
@RequestMapping("/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    @GetMapping("/user-list")
    public String listUsers(Model model) { ... }
    
    @GetMapping("/user-form")
    public String showForm(Model model) { ... }
    
    @GetMapping("/user-form")
    public String editUser(@RequestParam Long id, Model model) { ... }
    
    @PostMapping("/save")
    public String saveUser(@Valid @ModelAttribute User user, 
                          BindingResult result, 
                          RedirectAttributes redirectAttributes,
                          Model model) { ... }
    
    @GetMapping("/delete")
    public String deleteUser(@RequestParam Long id, 
                            RedirectAttributes redirectAttributes) { ... }
}
```

---

## Model Attributes Conventions

**Common Attributes**:
- `successMessage`: Green success banner (flash scope)
- `errorMessage`: Red error banner (flash scope)
- `user`: User form object (create/edit)
- `users`: List of all users (list page)
- `formTitle`: Dynamic form heading

**BindingResult**:
- Field errors: Accessible via `<form:errors path="fieldName" />`
- Global errors: Accessible via `<form:errors path="*" />`

---

## Notes

- **No REST API**: This is a traditional Spring MVC application with server-side rendering
- **No JSON responses**: All responses are JSP view renders or redirects
- **Session management**: Default servlet session (30-minute timeout)
- **Error pages**: Standard servlet error handling (web.xml configuration)
