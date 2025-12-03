# Spring MVC Migration Specification

## Document Information

**Project**: Struts Demo to Spring MVC Migration  
**Target Framework**: Spring MVC with Jakarta namespace, Java 21  
**Created**: 2025-12-02  
**Version**: 1.0  

**Referenced Documents**:
- Constitution: `springmvcnewapp/.specify/memory/constitution.md`
- Analysis: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-Analysis.md`
- File Reference: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-FileRef.json`

---

## Table of Contents

1. [Epic Overview](#epic-overview)
2. [User Stories](#user-stories)
   - [US-001: Home Page Display](#us-001-home-page-display)
   - [US-002: List All Users](#us-002-list-all-users)
   - [US-003: Create New User](#us-003-create-new-user)
   - [US-004: Edit Existing User](#us-004-edit-existing-user)
   - [US-005: Delete User](#us-005-delete-user)
   - [US-006: Form Validation](#us-006-form-validation)
3. [Technical User Stories](#technical-user-stories)
   - [TS-001: Maven Configuration](#ts-001-maven-configuration)
   - [TS-002: Spring MVC Configuration](#ts-002-spring-mvc-configuration)
   - [TS-003: Web Application Configuration](#ts-003-web-application-configuration)
   - [TS-004: Service Layer Migration](#ts-004-service-layer-migration)
   - [TS-005: Layout Template Migration](#ts-005-layout-template-migration)
   - [TS-006: Test Suite Implementation](#ts-006-test-suite-implementation)

---

## Epic Overview

**Epic**: Migrate Struts 2 User Management Application to Spring MVC

**Description**: Convert the existing Struts 2 application to Spring MVC framework while maintaining all existing functionality. The application provides CRUD operations for user management with an H2 in-memory database.

**Business Value**: 
- Modernize technology stack to Spring MVC (industry standard)
- Improve maintainability with Spring's dependency injection
- Enhance testability with Spring Test framework
- Remove deprecated Apache Tiles dependency
- Upgrade to Java 21 for better performance and security

**Success Criteria**:
- All user-facing functionality preserved
- Application compiles successfully with Spring MVC
- All tests pass with 80% minimum coverage
- No Struts or Tiles dependencies remain
- Application deployable as WAR file

---

## User Stories

### US-001: Home Page Display

**As a** user  
**I want to** view the application home page  
**So that** I can understand the application's features and navigate to user management

**Priority**: High  
**Story Points**: 2  
**Dependencies**: TS-002 (Spring MVC Configuration), TS-005 (Layout Template Migration)

#### Acceptance Criteria

**Given** I am on the application  
**When** I navigate to the root URL `/` or `/home`  
**Then** I should see the home page with:
- Application title "Spring MVC Demo Application"
- Welcome message describing the application
- Feature list (User Management, Spring MVC Framework, H2 Database, JSP Templates)
- Quick start section with links to "View Users" and "Add New User"
- Database information section
- Standard layout (header, menu, content, footer)

**Given** I am on the home page  
**When** I click "View Users" link  
**Then** I should be redirected to the user list page at `/users`

**Given** I am on the home page  
**When** I click "Add New User" link  
**Then** I should be redirected to the user form page at `/users/new`

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Direct navigation to `/` | Should display home page |
| Direct navigation to `/home` | Should display home page |
| Home page load with no database connection | Should display page but show warning message |
| Navigation link failure | Should display error message and stay on current page |

#### Error Scenarios

| Error Condition | HTTP Status | Expected Response |
|----------------|-------------|-------------------|
| Server error during page load | 500 | Error page with message "Unable to load home page" |
| Invalid URL path | 404 | Error page with message "Page not found" |

#### Technical Notes

- **Controller**: `HomeController` with `@GetMapping("/")` and `@GetMapping("/home")`
- **View**: `/WEB-INF/jsp/home.jsp`
- **No business logic required** - simple page rendering

---

### US-002: List All Users

**As a** user  
**I want to** view a list of all users  
**So that** I can see all registered users and access their details

**Priority**: High  
**Story Points**: 3  
**Dependencies**: TS-004 (Service Layer Migration), TS-005 (Layout Template Migration)

#### Acceptance Criteria

**Given** the database contains users  
**When** I navigate to `/users` or click "User List" in the menu  
**Then** I should see a table displaying all users with columns:
- ID
- First Name
- Last Name
- Email
- Phone
- Actions (Edit and Delete buttons)

**Given** I am viewing the user list  
**When** the list contains users  
**Then** each row should display:
- User data in the respective columns
- "Edit" button linking to `/users/edit?userId={id}`
- "Delete" button linking to `/users/delete?userId={id}` with JavaScript confirmation

**Given** I am viewing the user list  
**When** I click the "Add New User" button  
**Then** I should be redirected to `/users/new`

**Given** the database contains no users  
**When** I view the user list  
**Then** I should see:
- Message "No users found"
- "Add the first user" link to `/users/new`

**Given** the database contains 3 sample users (John Doe, Jane Smith, Mike Johnson)  
**When** I view the user list on first load  
**Then** I should see all 3 users displayed in the table ordered by ID

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Large number of users (100+) | Display all users without pagination (future enhancement) |
| User with missing phone number | Display empty cell for phone column |
| User with very long email | Display full email without truncation |
| Simultaneous user deletion by another session | Show stale data until page refresh |
| Database connection lost | Show error message "Unable to retrieve users" |

#### Error Scenarios

| Error Condition | HTTP Status | Expected Response |
|----------------|-------------|-------------------|
| Database query failure | 500 | Error page with message "Error loading user list" |
| Service layer exception | 500 | Error page with message "Service unavailable" |

#### Technical Notes

- **Controller**: `UserController.listUsers(Model model)`
- **Service**: `UserService.getAllUsers()` - returns `List<User>`
- **View**: `/WEB-INF/jsp/users/user-list.jsp`
- **Model Attribute**: `users` (List<User>)
- **Query**: `SELECT * FROM users ORDER BY id`

---

### US-003: Create New User

**As a** user  
**I want to** create a new user account  
**So that** I can add new users to the system

**Priority**: High  
**Story Points**: 5  
**Dependencies**: US-006 (Form Validation), TS-004 (Service Layer Migration)

#### Acceptance Criteria

**Given** I want to create a new user  
**When** I navigate to `/users/new` or click "Add User" button  
**Then** I should see a form with:
- Title "Add New User"
- Input field for First Name (required, marked with *)
- Input field for Last Name (required, marked with *)
- Input field for Email (required, marked with *, type=email)
- Input field for Phone (optional)
- "Save User" button
- "Cancel" button linking back to user list

**Given** I have filled in all required fields correctly  
**When** I click "Save User"  
**Then** the system should:
- Validate the input data
- Insert the user into the database
- Generate a unique ID for the user
- Redirect to `/users` (user list)
- Display success message "User created successfully!"

**Given** I am on the user form  
**When** I click "Cancel"  
**Then** I should be redirected to `/users` without saving

**Given** I have entered valid data  
**When** the user is saved successfully  
**Then** the new user should appear in the user list

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Submit form without entering any data | Show validation errors for all required fields |
| Enter duplicate email address | Show error "Email already exists" (if unique constraint enforced) |
| Enter very long values (>50 chars for names) | Accept input and store (database allows VARCHAR(50)) |
| Special characters in name fields | Accept valid Unicode characters |
| Phone number with various formats | Accept any format (no format validation required) |
| Submit form multiple times quickly | Process only first submission, ignore duplicates |

#### Error Scenarios

| Error Condition | HTTP Status | Expected Response |
|----------------|-------------|-------------------|
| Validation failure | 200 (redisplay form) | Form with validation errors displayed |
| Database insert failure | 500 | Form with error message "Error saving user" |
| Database connection lost | 500 | Form with error message "Database unavailable" |
| Required field missing | 200 (redisplay form) | Field-specific error message |

#### Validation Rules

| Field | Rules | Error Message |
|-------|-------|---------------|
| First Name | Required, not empty | "First name is required" |
| Last Name | Required, not empty | "Last name is required" |
| Email | Required, not empty, valid email format | "Email is required" / "Please enter a valid email address" |
| Phone | Optional | N/A |

#### Technical Notes

- **Controller**: 
  - `UserController.showNewUserForm(Model model)` - GET `/users/new`
  - `UserController.saveUser(@Valid @ModelAttribute User, BindingResult, RedirectAttributes)` - POST `/users`
- **Service**: `UserService.save(User user)` - inserts new user
- **View**: `/WEB-INF/jsp/users/user-form.jsp`
- **Validation**: Use `@Valid`, `@NotNull`, `@NotEmpty`, `@Email` annotations
- **Redirect**: Use `RedirectAttributes.addFlashAttribute()` for success message

---

### US-004: Edit Existing User

**As a** user  
**I want to** edit an existing user's information  
**So that** I can update user details when they change

**Priority**: High  
**Story Points**: 5  
**Dependencies**: US-006 (Form Validation), TS-004 (Service Layer Migration)

#### Acceptance Criteria

**Given** I want to edit a user  
**When** I click the "Edit" button for a user in the user list  
**Then** I should be redirected to `/users/edit?userId={id}` and see:
- Title "Edit User"
- Form pre-filled with current user data:
  - First Name (editable, required)
  - Last Name (editable, required)
  - Email (editable, required)
  - Phone (editable, optional)
- "Save User" button
- "Cancel" button

**Given** I have modified user information  
**When** I click "Save User" with valid data  
**Then** the system should:
- Validate the updated data
- Update the user in the database
- Redirect to `/users` (user list)
- Display success message "User updated successfully!"

**Given** I am editing a user  
**When** I click "Cancel"  
**Then** I should be redirected to `/users` without saving changes

**Given** I provide an invalid user ID  
**When** I navigate to `/users/edit?userId=999` (non-existent ID)  
**Then** I should see error message "User not found with ID: 999" and remain on user list or error page

**Given** I have successfully updated a user  
**When** I view the user list  
**Then** I should see the updated information displayed

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Edit user and clear required field | Show validation error for required field |
| Edit user's email to existing email | Show error "Email already exists" (if unique constraint enforced) |
| User ID parameter missing | Show error "User ID is required" |
| Invalid user ID format (non-numeric) | Show error "Invalid user ID" |
| User deleted by another session | Show error "User not found" |
| Concurrent edits by multiple users | Last save wins (no optimistic locking) |
| Browser back button after save | Show user list, not form |

#### Error Scenarios

| Error Condition | HTTP Status | Expected Response |
|----------------|-------------|-------------------|
| User not found | 404 or 200 | Error message "User not found with ID: {id}" |
| Validation failure | 200 (redisplay form) | Form with validation errors and current data |
| Database update failure | 500 | Form with error message "Error updating user" |
| Missing userId parameter | 400 | Error message "User ID is required for editing" |

#### Validation Rules

Same as US-003 (Create New User)

#### Technical Notes

- **Controller**: 
  - `UserController.editUser(@RequestParam Long userId, Model model)` - GET `/users/edit`
  - `UserController.saveUser(@Valid @ModelAttribute User, BindingResult, RedirectAttributes)` - POST `/users`
- **Service**: 
  - `UserService.getUserById(Long id)` - retrieves user for editing
  - `UserService.save(User user)` - updates existing user
- **View**: Same form as create (`/WEB-INF/jsp/users/user-form.jsp`)
- **Hidden Field**: `user.id` to distinguish create vs. update

---

### US-005: Delete User

**As a** user  
**I want to** delete a user account  
**So that** I can remove users who are no longer needed

**Priority**: Medium  
**Story Points**: 3  
**Dependencies**: TS-004 (Service Layer Migration)

#### Acceptance Criteria

**Given** I want to delete a user  
**When** I click the "Delete" button for a user in the user list  
**Then** I should see a JavaScript confirmation dialog asking "Are you sure you want to delete this user?"

**Given** the confirmation dialog is displayed  
**When** I click "OK"  
**Then** the system should:
- Delete the user from the database
- Redirect to `/users` (user list)
- Display success message "User deleted successfully!"
- Remove the user from the displayed list

**Given** the confirmation dialog is displayed  
**When** I click "Cancel"  
**Then** the user should NOT be deleted and I should remain on the user list

**Given** I provide a valid user ID  
**When** the user is successfully deleted  
**Then** I should no longer see that user in the user list

**Given** I provide an invalid user ID  
**When** I attempt to delete a non-existent user  
**Then** I should see error message "User not found with ID: {id}" or "Error deleting user"

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Delete last user in database | Show empty state message "No users found" |
| Delete one of the sample users | User is removed, other sample users remain |
| User ID parameter missing | Show error "User ID is required for deletion" |
| Invalid user ID format | Show error "Invalid user ID" |
| User already deleted by another session | Show error message, no exception thrown |
| Network interruption during delete | Show error, user may or may not be deleted |
| Delete button clicked multiple times | Process first request, ignore subsequent requests |

#### Error Scenarios

| Error Condition | HTTP Status | Expected Response |
|----------------|-------------|-------------------|
| User not found | 200 (redirect with error) | Flash error message "User not found" |
| Database delete failure | 500 | Error page with message "Error deleting user" |
| Missing userId parameter | 400 | Error message "User ID is required for deletion" |
| Database constraint violation | 500 | Error message "Cannot delete user due to constraints" |

#### Technical Notes

- **Controller**: `UserController.deleteUser(@RequestParam Long userId, RedirectAttributes redirectAttributes)` - GET `/users/delete`
- **Service**: `UserService.deleteUser(Long id)` - deletes user
- **Query**: `DELETE FROM users WHERE id = ?`
- **Confirmation**: Client-side JavaScript `onclick="return confirm('Are you sure...')"`
- **Redirect**: Always redirect to `/users` after delete attempt

---

### US-006: Form Validation

**As a** user  
**I want to** see clear validation messages when I enter invalid data  
**So that** I can correct my input and successfully save user information

**Priority**: High  
**Story Points**: 3  
**Dependencies**: US-003 (Create User), US-004 (Edit User)

#### Acceptance Criteria

**Given** I am on the user form  
**When** I submit the form without entering First Name  
**Then** I should see error message "First name is required" next to the First Name field

**Given** I am on the user form  
**When** I submit the form without entering Last Name  
**Then** I should see error message "Last name is required" next to the Last Name field

**Given** I am on the user form  
**When** I submit the form without entering Email  
**Then** I should see error message "Email is required" next to the Email field

**Given** I am on the user form  
**When** I enter an invalid email format (e.g., "test@invalid")  
**Then** I should see error message "Please enter a valid email address" next to the Email field

**Given** I am on the user form  
**When** I submit with validation errors  
**Then** the form should:
- Redisplay with all entered data preserved
- Show field-specific error messages in red
- Keep the form title ("Add New User" or "Edit User")
- Retain all other form elements

**Given** I correct all validation errors  
**When** I resubmit the form  
**Then** the user should be saved successfully without errors

#### Edge Cases

| Scenario | Expected Behavior |
|----------|-------------------|
| Enter whitespace-only in required field | Show "field is required" error |
| Enter valid data then clear required field | Show validation error on submit |
| Multiple validation errors | Show all error messages simultaneously |
| Valid email formats | Accept: user@domain.com, user.name@domain.co.uk, user+tag@domain.com |
| Invalid email formats | Reject: @domain.com, user@, user@domain, plain text |
| Email case sensitivity | Accept emails in any case (lowercase, uppercase, mixed) |
| Phone field left empty | No validation error (optional field) |

#### Validation Rules Summary

| Field | Required | Format | Max Length | Error Messages |
|-------|----------|--------|------------|----------------|
| First Name | Yes | Text | 50 | "First name is required" |
| Last Name | Yes | Text | 50 | "Last name is required" |
| Email | Yes | Valid email | 100 | "Email is required" / "Please enter a valid email address" |
| Phone | No | Any | 20 | N/A |

#### Error Message Display

- **Location**: Immediately below the corresponding input field
- **Style**: Red text color (`color: #e74c3c`)
- **CSS Class**: `error` or use Spring's `<form:errors>` tag
- **Font Size**: Slightly smaller than normal text (12px)

#### Technical Notes

- **Validation Annotations**: 
  - `@NotNull` for required fields
  - `@NotEmpty` for non-blank requirement
  - `@Email` for email format
  - `@Size(max=50)` for length constraints
- **Controller**: Use `@Valid` annotation and `BindingResult` parameter
- **View**: Use `<form:errors path="fieldName">` for displaying errors
- **Server-side validation**: Always validate on server, client-side validation optional

---

## Technical User Stories

### TS-001: Maven Configuration

**As a** developer  
**I want to** configure Maven dependencies for Spring MVC  
**So that** the project compiles with Spring framework instead of Struts

**Priority**: Critical  
**Story Points**: 2  
**Dependencies**: None (must be completed first)

#### Acceptance Criteria

**Given** the project uses Struts dependencies  
**When** I update the pom.xml  
**Then** all Struts dependencies should be removed:
- `struts2-core`
- `struts2-convention-plugin`
- `struts2-config-browser-plugin`
- `struts2-tiles-plugin`

**Given** Struts dependencies are removed  
**When** I update the pom.xml  
**Then** Spring MVC dependencies should be added:
- `spring-webmvc`
- `spring-context`
- `spring-web`
- `spring-core`
- `spring-test` (test scope)

**Given** the project uses Java 8  
**When** I update Maven configuration  
**Then** Java version should be updated to 21:
- `maven.compiler.source = 21`
- `maven.compiler.target = 21`

**Given** the project uses javax namespace  
**When** I update dependencies  
**Then** Jakarta dependencies should be used:
- Replace `javax.servlet-api` with `jakarta.servlet-api` (6.0.0+)
- Add `jakarta.servlet.jsp.jstl-api` (3.0.0+)

**Given** the project uses JUnit 4  
**When** I update test dependencies  
**Then** JUnit 5 (Jupiter) should be configured:
- Remove `junit:junit:4.13.2`
- Add `junit-jupiter-api` and `junit-jupiter-engine` (5.9.0+)
- Add `mockito-core` and `mockito-junit-jupiter`

**Given** Maven configuration is updated  
**When** I run `mvn clean compile`  
**Then** the build should succeed without errors

#### Configuration Details

**Properties to Update**:
```xml
<maven.compiler.source>21</maven.compiler.source>
<maven.compiler.target>21</maven.compiler.target>
<spring.version>6.1.0</spring.version>
<junit.version>5.10.0</junit.version>
```

**Dependencies to Add**:
- spring-webmvc (Spring version)
- spring-context (Spring version)
- spring-test (Spring version, test scope)
- jakarta.servlet-api (6.0.0, provided scope)
- jakarta.servlet.jsp.jstl-api (3.0.0)
- junit-jupiter-api (JUnit version, test scope)
- junit-jupiter-engine (JUnit version, test scope)
- mockito-core (5.5.0+, test scope)

**Dependencies to Keep**:
- `h2` (1.4.200 or latest)
- `jstl` (upgrade to Jakarta version if needed)

#### Verification

```bash
mvn clean compile
# Should complete successfully

mvn dependency:tree
# Should show Spring dependencies, no Struts dependencies
```

---

### TS-002: Spring MVC Configuration

**As a** developer  
**I want to** configure Spring MVC with Java-based configuration  
**So that** the application uses Spring's DispatcherServlet and component scanning

**Priority**: Critical  
**Story Points**: 3  
**Dependencies**: TS-001 (Maven Configuration)

#### Acceptance Criteria

**Given** Spring MVC dependencies are available  
**When** I create Spring configuration classes  
**Then** I should have:
- `WebMvcConfig` class with `@Configuration`, `@EnableWebMvc`, `@ComponentScan`
- ViewResolver bean configured for JSP views
- Resource handler for static resources
- Default servlet handler configuration

**Given** Spring configuration is created  
**When** the application starts  
**Then** Spring should:
- Enable component scanning for `com.example.newapp` package
- Configure JSP view resolution with prefix `/WEB-INF/jsp/` and suffix `.jsp`
- Enable annotation-driven MVC
- Register resource handlers for CSS/JS if needed

**Given** ViewResolver is configured  
**When** a controller returns a view name like "home"  
**Then** Spring should resolve it to `/WEB-INF/jsp/home.jsp`

#### Configuration Class Structure

```java
@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.example.newapp")
public class WebMvcConfig implements WebMvcConfigurer {
    
    @Bean
    public ViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/WEB-INF/jsp/");
        resolver.setSuffix(".jsp");
        resolver.setViewClass(JstlView.class);
        return resolver;
    }
    
    @Override
    public void configureDefaultServletHandling(DefaultServletHandlerConfigurer configurer) {
        configurer.enable();
    }
    
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/resources/**")
                .addResourceLocations("/resources/");
    }
}
```

#### File Locations

- **Configuration**: `src/main/java/com/example/newapp/config/WebMvcConfig.java`
- **Package for scanning**: `com.example.newapp.*`

---

### TS-003: Web Application Configuration

**As a** developer  
**I want to** update web.xml to use Spring's DispatcherServlet  
**So that** Spring MVC handles all requests instead of Struts filter

**Priority**: Critical  
**Story Points**: 2  
**Dependencies**: TS-002 (Spring MVC Configuration)

#### Acceptance Criteria

**Given** web.xml uses Struts filter  
**When** I update the configuration  
**Then** the Struts filter should be removed:
- Remove `<filter>` with `StrutsPrepareAndExecuteFilter`
- Remove `<filter-mapping>` for Struts

**Given** Struts filter is removed  
**When** I configure Spring  
**Then** DispatcherServlet should be added:
- `<servlet>` with `DispatcherServlet` class
- `<servlet-mapping>` with URL pattern `/`
- Context configuration location parameter

**Given** web.xml uses Tiles listener  
**When** I update the configuration  
**Then** Tiles components should be removed:
- Remove `StrutsTilesListener`
- Remove Tiles context parameters

**Given** DispatcherServlet is configured  
**When** the application starts  
**Then** Spring should:
- Load Spring configuration from specified location
- Handle all requests via DispatcherServlet
- Process annotation-based controllers

#### Web.xml Configuration

```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="https://jakarta.ee/xml/ns/jakartaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="https://jakarta.ee/xml/ns/jakartaee
         https://jakarta.ee/xml/ns/jakartaee/web-app_6_0.xsd"
         version="6.0">
    
    <display-name>Spring MVC Demo Application</display-name>
    
    <!-- Spring DispatcherServlet -->
    <servlet>
        <servlet-name>dispatcher</servlet-name>
        <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
        <init-param>
            <param-name>contextClass</param-name>
            <param-value>org.springframework.web.context.support.AnnotationConfigWebApplicationContext</param-value>
        </init-param>
        <init-param>
            <param-name>contextConfigLocation</param-name>
            <param-value>com.example.newapp.config.WebMvcConfig</param-value>
        </init-param>
        <load-on-startup>1</load-on-startup>
    </servlet>
    
    <servlet-mapping>
        <servlet-name>dispatcher</servlet-name>
        <url-pattern>/</url-pattern>
    </servlet-mapping>
    
    <!-- Session Configuration -->
    <session-config>
        <session-timeout>30</session-timeout>
    </session-config>
</web-app>
```

---

### TS-004: Service Layer Migration

**As a** developer  
**I want to** migrate UserService to use Spring dependency injection  
**So that** the service is managed by Spring container instead of singleton pattern

**Priority**: High  
**Story Points**: 3  
**Dependencies**: TS-002 (Spring MVC Configuration)

#### Acceptance Criteria

**Given** UserService uses singleton pattern  
**When** I add Spring annotations  
**Then** the service should:
- Have `@Service` annotation on the class
- Remove singleton instance and getInstance() method
- Be managed by Spring as a singleton bean
- Be injectable via `@Autowired` in controllers

**Given** UserService uses direct JDBC  
**When** I review the implementation  
**Then** the service should maintain current JDBC implementation (or optionally migrate to JdbcTemplate)

**Given** UserService is Spring-managed  
**When** UserController needs the service  
**Then** the service should be injected via constructor:
```java
@Controller
public class UserController {
    private final UserService userService;
    
    @Autowired
    public UserController(UserService userService) {
        this.userService = userService;
    }
}
```

**Given** Service is annotated with @Service  
**When** I run the application  
**Then** Spring should:
- Detect the service via component scanning
- Create a single instance (singleton scope)
- Make it available for injection

#### Migration Steps

1. Add `@Service` annotation to UserService class
2. Remove `private static UserService instance` field
3. Remove `getInstance()` static method
4. Make constructor public (or use default)
5. Inject into controllers using constructor injection with `@Autowired`

#### Example Service Class

```java
@Service
public class UserService {
    
    public UserService() {
        initializeDatabase();
        insertSampleData();
    }
    
    // Keep all existing methods
    public List<User> getAllUsers() { ... }
    public User getUserById(Long id) { ... }
    public void save(User user) { ... }
    public void deleteUser(Long id) { ... }
}
```

---

### TS-005: Layout Template Migration

**As a** developer  
**I want to** replace Apache Tiles with JSP includes  
**So that** the application uses standard JSP composition without Tiles dependency

**Priority**: High  
**Story Points**: 5  
**Dependencies**: TS-002 (Spring MVC Configuration)

#### Acceptance Criteria

**Given** the application uses Tiles base layout  
**When** I create a new layout structure  
**Then** I should have:
- Base layout JSP with `<jsp:include>` directives
- Header, menu, and footer as separate JSP fragments
- No Tiles tags or configuration

**Given** each page uses Tiles definitions  
**When** I migrate to JSP includes  
**Then** each content page should:
- Include the base layout wrapper
- Define its content within the layout structure
- Not reference Tiles tags

**Given** Tiles configuration exists  
**When** I complete the migration  
**Then** tiles.xml should be deleted

#### Layout Structure

**Base Layout**: `/WEB-INF/jsp/layout/base.jsp`
```jsp
<!DOCTYPE html>
<html>
<head>
    <title>${pageTitle}</title>
    <!-- Common head content -->
</head>
<body>
    <jsp:include page="/WEB-INF/jsp/layout/header.jsp"/>
    <div class="content-wrapper">
        <jsp:include page="/WEB-INF/jsp/layout/menu.jsp"/>
        <div class="main-content">
            <jsp:include page="${contentPage}"/>
        </div>
    </div>
    <jsp:include page="/WEB-INF/jsp/layout/footer.jsp"/>
</body>
</html>
```

**Content Pages**: Use the layout by setting attributes
```jsp
<c:set var="pageTitle" value="Home - Spring MVC Demo" scope="request"/>
<c:set var="contentPage" value="/WEB-INF/jsp/pages/home-content.jsp" scope="request"/>
<jsp:include page="/WEB-INF/jsp/layout/base.jsp"/>
```

Or use a simpler approach with direct includes on each page.

#### File Structure

```
/WEB-INF/jsp/
├── layout/
│   ├── header.jsp
│   ├── menu.jsp
│   └── footer.jsp
├── users/
│   ├── user-list.jsp
│   └── user-form.jsp
└── home.jsp
```

---

### TS-006: Test Suite Implementation

**As a** developer  
**I want to** create comprehensive tests with 80% coverage  
**So that** the application is well-tested and maintainable

**Priority**: High  
**Story Points**: 8  
**Dependencies**: TS-004 (Service Layer), All US stories

#### Acceptance Criteria

**Given** the application has service layer  
**When** I create unit tests  
**Then** I should have tests for:
- UserService.getAllUsers()
- UserService.getUserById()
- UserService.save() (insert)
- UserService.save() (update)
- UserService.deleteUser()

**Given** the application has controllers  
**When** I create integration tests  
**Then** I should have MockMvc tests for:
- HomeController: GET /
- UserController: GET /users (list)
- UserController: GET /users/new (show form)
- UserController: POST /users (create)
- UserController: GET /users/edit?userId={id} (edit form)
- UserController: POST /users (update)
- UserController: GET /users/delete?userId={id} (delete)

**Given** tests are implemented  
**When** I run `mvn test`  
**Then** all tests should pass

**Given** tests are complete  
**When** I check code coverage  
**Then** coverage should be at least 80%

#### Test Structure

**Service Tests**: `src/test/java/com/example/newapp/service/UserServiceTest.java`
```java
@ExtendWith(MockitoExtension.class)
class UserServiceTest {
    @Mock
    private UserRepository userRepository;
    
    @InjectMocks
    private UserService userService;
    
    @Test
    void shouldReturnAllUsers_whenGetAllUsersCalled() { ... }
    
    @Test
    void shouldReturnUser_whenValidIdProvided() { ... }
    
    // More tests...
}
```

**Controller Tests**: `src/test/java/com/example/newapp/controller/UserControllerTest.java`
```java
@WebMvcTest(UserController.class)
class UserControllerTest {
    @Autowired
    private MockMvc mockMvc;
    
    @MockBean
    private UserService userService;
    
    @Test
    void shouldReturnUserList_whenGetUsers() throws Exception {
        mockMvc.perform(get("/users"))
               .andExpect(status().isOk())
               .andExpect(view().name("users/user-list"))
               .andExpect(model().attributeExists("users"));
    }
    
    // More tests...
}
```

#### Test Coverage Requirements

| Component | Minimum Coverage |
|-----------|-----------------|
| Controllers | 80% |
| Services | 90% |
| Models | 50% (getters/setters) |
| Overall | 80% |

---

## Non-Functional Requirements

### NFR-001: Performance
- Page load time: < 2 seconds
- Database query response: < 100ms
- Form submission: < 500ms

### NFR-002: Compatibility
- Browser support: Modern browsers (Chrome, Firefox, Edge, Safari)
- Java version: 21+
- Servlet container: Tomcat 10+ or similar Jakarta EE compatible container

### NFR-003: Security
- Input validation on all form fields
- SQL injection prevention (parameterized queries)
- XSS prevention (proper output escaping in JSPs)
- CSRF protection (Spring Security if implemented)

### NFR-004: Maintainability
- Follow Spring MVC best practices
- Use dependency injection throughout
- Consistent code style and naming conventions
- Comprehensive test coverage (80%+)

### NFR-005: Build and Deployment
- Maven build: `mvn clean package` creates deployable WAR
- No build errors or warnings
- All tests pass before deployment
- Application starts without errors

---

## Definition of Done

A user story is considered complete when:

1. ✅ **Code Implementation**: All acceptance criteria implemented
2. ✅ **Code Quality**: Code follows constitution guidelines and Spring MVC best practices
3. ✅ **Tests Written**: Unit and/or integration tests created
4. ✅ **Tests Pass**: All tests execute successfully
5. ✅ **Build Success**: `mvn clean compile` succeeds without errors
6. ✅ **Coverage**: Contribution to 80% overall coverage
7. ✅ **No Struts Code**: No Struts dependencies or tags remain
8. ✅ **Documentation**: Code comments for complex logic
9. ✅ **Edge Cases**: Known edge cases handled appropriately
10. ✅ **Manual Test**: Functionality verified in running application

---

## Glossary

| Term | Definition |
|------|------------|
| **Action** | Struts 2 controller component (legacy) |
| **Controller** | Spring MVC component handling HTTP requests |
| **Model** | Domain object representing business entity |
| **Service** | Business logic layer component |
| **ViewResolver** | Spring component resolving view names to JSP files |
| **DispatcherServlet** | Spring MVC front controller |
| **Flash Attribute** | Model attribute passed via redirect |
| **BindingResult** | Spring MVC object holding validation results |
| **MockMvc** | Spring Test framework for testing controllers |

---

## Document Version Control

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-12-02 | Migration Team | Initial specification created from analysis |

---

**End of Specification Document**
