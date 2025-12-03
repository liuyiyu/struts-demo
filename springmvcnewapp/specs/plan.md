# Spring MVC Migration Implementation Plan

## Document Information

**Project**: Struts Demo to Spring MVC Migration  
**Target Framework**: Spring MVC with Jakarta namespace, Java 21  
**Created**: 2025-12-02  
**Version**: 1.0  

**Referenced Documents**:
- Constitution: `springmvcnewapp/.specify/memory/constitution.md`
- Analysis: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-Analysis.md`
- File Reference: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-FileRef.json`
- Specification: `springmvcnewapp/specs/specs.md`

**Legacy Project**: `struts-demo/` (READ-ONLY REFERENCE)  
**Target Project**: `springmvcnewapp/` (ACTIVE DEVELOPMENT)

---

## Table of Contents

1. [Executive Summary](#executive-summary)
2. [Technical Context](#technical-context)
3. [Project Structure](#project-structure)
4. [Implementation Phases](#implementation-phases)
5. [API Contracts](#api-contracts)
6. [Database Schema](#database-schema)
7. [Dependencies Management](#dependencies-management)
8. [Testing Strategy](#testing-strategy)
9. [Build and Deployment](#build-and-deployment)
10. [Risk Management](#risk-management)

---

## Executive Summary

### Migration Scope

This plan outlines the complete migration of a Struts 2 user management application to Spring MVC framework. The migration involves converting 2 Action classes to Controllers, 1 Service with 5 methods, 1 Model class, 7 JSP pages, and 4 configuration files.

### Timeline and Effort

- **Total Estimated Effort**: 2-3 days (16-24 hours)
- **Number of Phases**: 5
- **Number of Components**: 12 major components
- **Test Coverage Target**: 80% minimum

### Success Metrics

- ✅ Zero Struts dependencies in final build
- ✅ All 12 user stories implemented and tested
- ✅ Build success: `mvn clean compile`
- ✅ All tests pass: `mvn test`
- ✅ Code coverage ≥ 80%
- ✅ Deployable WAR file: `mvn clean package`

---

## Technical Context

### Technology Stack Comparison

| Component | Legacy (Struts 2) | Target (Spring MVC) |
|-----------|-------------------|---------------------|
| **Framework** | Struts 2.5.30 | Spring MVC 6.1.0 |
| **Java Version** | Java 8 | Java 21 |
| **Servlet API** | javax.servlet 3.1.0 | jakarta.servlet 6.0.0 |
| **View Technology** | JSP + Struts Tags | JSP + Spring Form Tags + JSTL |
| **Template Engine** | Apache Tiles 3.0 | JSP Includes |
| **Dependency Injection** | None (Singleton pattern) | Spring DI (Constructor injection) |
| **Configuration** | XML (struts.xml, tiles.xml) | Java-based (@Configuration) |
| **Testing** | JUnit 4 | JUnit 5 + Mockito |
| **Build Tool** | Maven | Maven |
| **Database** | H2 In-Memory (JDBC) | H2 In-Memory (JDBC/JdbcTemplate) |

### Package Structure Migration

**Legacy** (`struts-demo`):
```
com.example
├── action/          → Struts Actions
├── model/           → POJOs
└── service/         → Business logic (singleton)
```

**Target** (`springmvcnewapp`):
```
com.example.newapp
├── config/          → Spring configuration classes
│   ├── WebMvcConfig.java
│   └── WebSecurityConfig.java (future)
├── controller/      → Spring MVC Controllers
│   ├── HomeController.java
│   └── UserController.java
├── service/         → Service interfaces and implementations
│   ├── UserService.java
│   └── impl/
│       └── UserServiceImpl.java
├── model/           → Domain models
│   └── User.java
├── dto/             → Data Transfer Objects (if needed)
├── repository/      → Data access layer (future)
├── exception/       → Custom exceptions
└── validator/       → Custom validators (future)
```

### View Structure Migration

**Legacy**:
```
webapp/
├── index.jsp
├── WEB-INF/
│   ├── tiles.xml
│   ├── web.xml
│   └── tiles/
│       ├── layout/
│       │   ├── base-layout.jsp
│       │   ├── header.jsp
│       │   ├── menu.jsp
│       │   └── footer.jsp
│       └── pages/
│           ├── home.jsp
│           ├── user-list.jsp
│           └── user-form.jsp
```

**Target**:
```
webapp/
├── WEB-INF/
│   ├── web.xml
│   └── jsp/
│       ├── layout/
│       │   ├── header.jsp
│       │   ├── menu.jsp
│       │   └── footer.jsp
│       ├── users/
│       │   ├── user-list.jsp
│       │   └── user-form.jsp
│       └── home.jsp
└── resources/
    ├── css/
    └── js/
```

### Configuration Context

#### Spring MVC Configuration

**WebMvcConfig.java** - Main Spring MVC configuration:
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

#### Web Application Context

**web.xml** - Servlet configuration:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="https://jakarta.ee/xml/ns/jakartaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="https://jakarta.ee/xml/ns/jakartaee
         https://jakarta.ee/xml/ns/jakartaee/web-app_6_0.xsd"
         version="6.0">
    
    <display-name>Spring MVC Demo Application</display-name>
    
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
    
    <session-config>
        <session-timeout>30</session-timeout>
    </session-config>
</web-app>
```

---

## Project Structure

### Complete Directory Layout

```
springmvcnewapp/
├── pom.xml
├── README.md
├── .gitignore
├── specs/
│   ├── specs.md                    # User stories (completed)
│   ├── plan.md                     # This file
│   └── tasks.md                    # To be created in STEP05
├── .specify/
│   └── memory/
│       └── constitution.md         # Project principles (completed)
├── .github/
│   └── SDDOutput/
│       ├── RefProject-Implementation-Analysis.md      # Completed
│       └── RefProject-Implementation-FileRef.json     # Completed
├── guideline/
│   ├── GUIDELINE.md
│   └── Steps.md
└── src/
    ├── main/
    │   ├── java/
    │   │   └── com/
    │   │       └── example/
    │   │           └── newapp/
    │   │               ├── config/
    │   │               │   └── WebMvcConfig.java
    │   │               ├── controller/
    │   │               │   ├── HomeController.java
    │   │               │   └── UserController.java
    │   │               ├── service/
    │   │               │   ├── UserService.java
    │   │               │   └── impl/
    │   │               │       └── UserServiceImpl.java
    │   │               └── model/
    │   │                   └── User.java
    │   ├── resources/
    │   │   └── application.properties (optional)
    │   └── webapp/
    │       ├── WEB-INF/
    │       │   ├── web.xml
    │       │   └── jsp/
    │       │       ├── layout/
    │       │       │   ├── header.jsp
    │       │       │   ├── menu.jsp
    │       │       │   └── footer.jsp
    │       │       ├── users/
    │       │       │   ├── user-list.jsp
    │       │       │   └── user-form.jsp
    │       │       └── home.jsp
    │       └── resources/
    │           ├── css/
    │           │   └── style.css (optional)
    │           └── js/
    │               └── scripts.js (optional)
    └── test/
        └── java/
            └── com/
                └── example/
                    └── newapp/
                        ├── controller/
                        │   ├── HomeControllerTest.java
                        │   └── UserControllerTest.java
                        └── service/
                            └── UserServiceTest.java
```

---

## Implementation Phases

### Phase 1: Foundation Setup (4-6 hours)

**Objective**: Set up Spring MVC infrastructure and remove Struts dependencies

**Tasks**:
1. **Update Maven Dependencies** (TS-001)
   - Remove all Struts dependencies
   - Add Spring MVC dependencies
   - Update Java version to 21
   - Upgrade to Jakarta namespace
   - Add JUnit 5 and Mockito
   - **Verification**: `mvn clean compile` succeeds

2. **Create Spring Configuration** (TS-002)
   - Create `WebMvcConfig.java`
   - Configure component scanning
   - Configure ViewResolver
   - Configure resource handlers
   - **Verification**: Configuration class compiles

3. **Update Web Configuration** (TS-003)
   - Update `web.xml` for DispatcherServlet
   - Remove Struts filter
   - Remove Tiles listener
   - Configure Spring context
   - **Verification**: web.xml validates against Jakarta schema

**Deliverables**:
- Updated `pom.xml`
- `WebMvcConfig.java`
- Updated `web.xml`
- Clean compile without Struts dependencies

**Success Criteria**:
- ✅ `mvn clean compile` succeeds
- ✅ No Struts dependencies in dependency tree
- ✅ Spring context loads without errors

---

### Phase 2: Backend Migration (6-8 hours)

**Objective**: Convert Actions to Controllers and Service layer to Spring-managed beans

**Tasks**:

1. **Migrate Model Layer**
   - Copy `User.java` from legacy to new package
   - Add Jakarta validation annotations
   - Update package to `com.example.newapp.model`
   - **Verification**: Model compiles and has proper annotations

2. **Migrate Service Layer** (TS-004)
   - Create `UserService` interface (optional)
   - Convert `UserService` to Spring-managed bean
   - Add `@Service` annotation
   - Remove singleton pattern
   - Keep JDBC implementation
   - Initialize database in constructor
   - **Verification**: Service bean is detected by Spring

3. **Create HomeController** (US-001)
   - Create `HomeController.java`
   - Add `@Controller` annotation
   - Implement home page mapping: `@GetMapping("/")`
   - Return view name "home"
   - **Verification**: Controller mapping registered

4. **Create UserController - List** (US-002)
   - Create `UserController.java`
   - Add `@Controller` and `@RequestMapping("/users")`
   - Inject `UserService` via constructor
   - Implement `listUsers()`: `@GetMapping`
   - Retrieve all users from service
   - Add users to model
   - Return view "users/user-list"
   - **Verification**: Endpoint responds (view pending)

5. **Create UserController - Create** (US-003)
   - Implement `showNewUserForm()`: `@GetMapping("/new")`
   - Create new User object, add to model
   - Return view "users/user-form"
   - Implement `saveUser()`: `@PostMapping`
   - Add validation with `@Valid` and `BindingResult`
   - Save user via service
   - Add flash message
   - Redirect to user list
   - **Verification**: POST endpoint processes requests

6. **Create UserController - Edit** (US-004)
   - Implement `editUser()`: `@GetMapping("/edit")`
   - Accept `userId` as request parameter
   - Load user from service
   - Add to model
   - Return view "users/user-form"
   - Reuse `saveUser()` for update
   - **Verification**: Edit loads user data

7. **Create UserController - Delete** (US-005)
   - Implement `deleteUser()`: `@GetMapping("/delete")`
   - Accept `userId` as request parameter
   - Delete via service
   - Add flash message
   - Redirect to user list
   - **Verification**: Delete removes user

**Deliverables**:
- `User.java` with validation annotations
- `UserService.java` (Spring-managed)
- `HomeController.java`
- `UserController.java` with 7 methods

**Success Criteria**:
- ✅ All controllers compile
- ✅ Service is injectable
- ✅ Spring context starts successfully
- ✅ All endpoints are registered

---

### Phase 3: View Migration (4-6 hours)

**Objective**: Convert JSP pages from Struts tags to Spring Form tags and remove Tiles

**Tasks**:

1. **Create Layout Components** (TS-005)
   - Create `/WEB-INF/jsp/layout/header.jsp`
   - Create `/WEB-INF/jsp/layout/menu.jsp`
   - Create `/WEB-INF/jsp/layout/footer.jsp`
   - Update menu links to Spring URLs
   - Remove Tiles tags
   - Use JSTL `<c:url>` for links
   - **Verification**: Layout components render

2. **Create Home Page**
   - Create `/WEB-INF/jsp/home.jsp`
   - Include header, menu, footer
   - Replace Struts tags with JSTL
   - Update links using `<c:url>`
   - **Verification**: Home page displays

3. **Create User List Page**
   - Create `/WEB-INF/jsp/users/user-list.jsp`
   - Include layout components
   - Replace `<s:iterator>` with `<c:forEach>`
   - Replace `<s:property>` with `${...}` EL
   - Replace `<s:a>` with `<c:url>` + `<a>`
   - Display users table
   - Add Edit and Delete buttons
   - **Verification**: User list displays data

4. **Create User Form Page** (US-006)
   - Create `/WEB-INF/jsp/users/user-form.jsp`
   - Include layout components
   - Replace `<s:form>` with `<form:form>`
   - Replace `<s:textfield>` with `<form:input>`
   - Replace `<s:fielderror>` with `<form:errors>`
   - Add validation error display
   - Handle both create and edit modes
   - **Verification**: Form renders and submits

5. **Test All Views**
   - Navigate through all pages
   - Test all links and buttons
   - Verify layout consistency
   - Check responsive behavior
   - **Verification**: Manual testing complete

**Deliverables**:
- Layout components (header, menu, footer)
- `home.jsp`
- `users/user-list.jsp`
- `users/user-form.jsp`

**Success Criteria**:
- ✅ All pages render correctly
- ✅ No Struts tags remain
- ✅ All navigation links work
- ✅ Forms submit successfully

---

### Phase 4: Testing Implementation (4-6 hours)

**Objective**: Create comprehensive test suite with 80% coverage

**Tasks**:

1. **Service Unit Tests** (TS-006)
   - Create `UserServiceTest.java`
   - Use JUnit 5 and Mockito
   - Test `getAllUsers()`
   - Test `getUserById()`
   - Test `save()` for insert
   - Test `save()` for update
   - Test `deleteUser()`
   - **Verification**: All service tests pass

2. **Home Controller Tests**
   - Create `HomeControllerTest.java`
   - Use `@WebMvcTest(HomeController.class)`
   - Mock dependencies (if any)
   - Test GET `/` endpoint
   - Verify view name "home"
   - **Verification**: Controller tests pass

3. **User Controller Tests**
   - Create `UserControllerTest.java`
   - Use `@WebMvcTest(UserController.class)`
   - Mock `UserService`
   - Test GET `/users` (list)
   - Test GET `/users/new` (show form)
   - Test POST `/users` (create - success)
   - Test POST `/users` (create - validation errors)
   - Test GET `/users/edit?userId=1` (edit)
   - Test POST `/users` (update - success)
   - Test GET `/users/delete?userId=1` (delete)
   - **Verification**: All controller tests pass

4. **Coverage Analysis**
   - Run `mvn test` with coverage plugin
   - Analyze coverage report
   - Identify gaps
   - Add missing tests
   - **Verification**: Coverage ≥ 80%

**Deliverables**:
- `UserServiceTest.java`
- `HomeControllerTest.java`
- `UserControllerTest.java`
- Coverage report

**Success Criteria**:
- ✅ All tests pass: `mvn test`
- ✅ Code coverage ≥ 80%
- ✅ No test failures or errors

---

### Phase 5: Verification and Cleanup (2-3 hours)

**Objective**: Final verification, cleanup, and documentation

**Tasks**:

1. **Build Verification**
   - Run `mvn clean compile`
   - Run `mvn test`
   - Run `mvn clean package`
   - Verify WAR file creation
   - **Verification**: All Maven goals succeed

2. **Manual Testing**
   - Deploy to Tomcat/Jetty
   - Test home page
   - Test user list display
   - Test create user flow
   - Test edit user flow
   - Test delete user flow
   - Test form validation
   - Test edge cases
   - **Verification**: All functionality works

3. **Code Cleanup**
   - Remove unused imports
   - Format code consistently
   - Add JavaDoc comments
   - Remove debug statements
   - **Verification**: Code review complete

4. **Documentation**
   - Update README.md
   - Document build instructions
   - Document deployment steps
   - Create progress.md with checkmarks
   - **Verification**: Documentation complete

5. **Dependency Verification**
   - Run `mvn dependency:tree`
   - Verify no Struts dependencies
   - Verify no Tiles dependencies
   - Check for security vulnerabilities
   - **Verification**: Clean dependency tree

**Deliverables**:
- Deployable WAR file
- Updated documentation
- progress.md
- Clean codebase

**Success Criteria**:
- ✅ Application deploys successfully
- ✅ All manual tests pass
- ✅ No Struts/Tiles dependencies
- ✅ Documentation complete
- ✅ Code is production-ready

---

## API Contracts

### RESTful Endpoint Mapping

#### Home Controller

**Endpoint**: `GET /` or `GET /home`  
**Controller**: `HomeController.home()`  
**Purpose**: Display home page  
**Response**: Renders `home.jsp`  
**Model Attributes**: None  
**Success Response**: HTTP 200  

```java
@Controller
public class HomeController {
    
    @GetMapping({"/", "/home"})
    public String home() {
        return "home";
    }
}
```

---

#### User Controller

##### 1. List All Users

**Endpoint**: `GET /users`  
**Controller**: `UserController.listUsers(Model model)`  
**Purpose**: Display list of all users  
**Response**: Renders `users/user-list.jsp`  

**Request Parameters**: None

**Model Attributes**:
```java
{
    "users": List<User>  // All users from database
}
```

**Success Response**: HTTP 200  
**Error Response**: HTTP 500 if database error

**Example**:
```java
@GetMapping
public String listUsers(Model model) {
    List<User> users = userService.getAllUsers();
    model.addAttribute("users", users);
    return "users/user-list";
}
```

---

##### 2. Show New User Form

**Endpoint**: `GET /users/new`  
**Controller**: `UserController.showNewUserForm(Model model)`  
**Purpose**: Display empty form for creating new user  
**Response**: Renders `users/user-form.jsp`  

**Request Parameters**: None

**Model Attributes**:
```java
{
    "user": User  // Empty User object
}
```

**Success Response**: HTTP 200

**Example**:
```java
@GetMapping("/new")
public String showNewUserForm(Model model) {
    model.addAttribute("user", new User());
    return "users/user-form";
}
```

---

##### 3. Create User

**Endpoint**: `POST /users`  
**Controller**: `UserController.saveUser(@Valid @ModelAttribute("user") User user, BindingResult result, RedirectAttributes redirectAttributes)`  
**Purpose**: Save new user or update existing user  
**Response**: Redirects to `/users` or redisplays form with errors  

**Request Parameters**: None (data in form body)

**Form Data**:
```java
{
    "id": Long (null for new, value for update),
    "firstName": String (required),
    "lastName": String (required),
    "email": String (required, email format),
    "phone": String (optional)
}
```

**Validation Rules**:
- `firstName`: @NotNull, @NotEmpty
- `lastName`: @NotNull, @NotEmpty
- `email`: @NotNull, @NotEmpty, @Email

**Success Response**: 
- HTTP 302 (redirect to `/users`)
- Flash attribute: `message = "User created successfully!"` or `"User updated successfully!"`

**Validation Error Response**:
- HTTP 200 (redisplay form)
- BindingResult contains errors
- Form pre-filled with submitted data

**Example**:
```java
@PostMapping
public String saveUser(@Valid @ModelAttribute("user") User user,
                      BindingResult result,
                      RedirectAttributes redirectAttributes) {
    if (result.hasErrors()) {
        return "users/user-form";
    }
    
    try {
        userService.save(user);
        String message = (user.getId() == null) 
            ? "User created successfully!" 
            : "User updated successfully!";
        redirectAttributes.addFlashAttribute("message", message);
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("error", "Error saving user: " + e.getMessage());
    }
    
    return "redirect:/users";
}
```

---

##### 4. Show Edit User Form

**Endpoint**: `GET /users/edit?userId={id}`  
**Controller**: `UserController.editUser(@RequestParam Long userId, Model model)`  
**Purpose**: Display form pre-filled with user data for editing  
**Response**: Renders `users/user-form.jsp`  

**Request Parameters**:
```java
{
    "userId": Long (required)
}
```

**Model Attributes**:
```java
{
    "user": User  // User loaded from database
}
```

**Success Response**: HTTP 200  
**Error Responses**:
- HTTP 404 if user not found
- HTTP 400 if userId missing or invalid

**Example**:
```java
@GetMapping("/edit")
public String editUser(@RequestParam Long userId, Model model) {
    User user = userService.getUserById(userId);
    if (user == null) {
        throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found with ID: " + userId);
    }
    model.addAttribute("user", user);
    return "users/user-form";
}
```

---

##### 5. Delete User

**Endpoint**: `GET /users/delete?userId={id}`  
**Controller**: `UserController.deleteUser(@RequestParam Long userId, RedirectAttributes redirectAttributes)`  
**Purpose**: Delete user by ID  
**Response**: Redirects to `/users`  

**Request Parameters**:
```java
{
    "userId": Long (required)
}
```

**Success Response**: 
- HTTP 302 (redirect to `/users`)
- Flash attribute: `message = "User deleted successfully!"`

**Error Response**:
- HTTP 302 (redirect to `/users`)
- Flash attribute: `error = "Error deleting user: {error message}"`

**Example**:
```java
@GetMapping("/delete")
public String deleteUser(@RequestParam Long userId, RedirectAttributes redirectAttributes) {
    try {
        userService.deleteUser(userId);
        redirectAttributes.addFlashAttribute("message", "User deleted successfully!");
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("error", "Error deleting user: " + e.getMessage());
    }
    return "redirect:/users";
}
```

---

### Service Layer Contracts

#### UserService Interface

```java
@Service
public class UserService {
    
    /**
     * Retrieve all users from database
     * @return List of all users, ordered by ID
     */
    public List<User> getAllUsers();
    
    /**
     * Retrieve user by ID
     * @param id User ID
     * @return User object if found, null otherwise
     */
    public User getUserById(Long id);
    
    /**
     * Save user (insert if new, update if exists)
     * @param user User object to save
     * @throws RuntimeException if database operation fails
     */
    public void save(User user);
    
    /**
     * Delete user by ID
     * @param id User ID to delete
     * @throws RuntimeException if database operation fails
     */
    public void deleteUser(Long id);
}
```

**Service Implementation Details**:
- **Database Connection**: H2 in-memory (`jdbc:h2:mem:testdb;DB_CLOSE_DELAY=-1`)
- **User/Password**: `sa` / (empty)
- **Initialization**: Database and sample data initialized in constructor
- **Transaction Management**: None (auto-commit mode)
- **Error Handling**: RuntimeException on database errors

---

### Model Specifications

#### User Model

```java
package com.example.newapp.model;

import jakarta.validation.constraints.*;
import java.io.Serializable;

public class User implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    private Long id;
    
    @NotNull(message = "First name is required")
    @NotEmpty(message = "First name is required")
    @Size(max = 50, message = "First name must not exceed 50 characters")
    private String firstName;
    
    @NotNull(message = "Last name is required")
    @NotEmpty(message = "Last name is required")
    @Size(max = 50, message = "Last name must not exceed 50 characters")
    private String lastName;
    
    @NotNull(message = "Email is required")
    @NotEmpty(message = "Email is required")
    @Email(message = "Please enter a valid email address")
    @Size(max = 100, message = "Email must not exceed 100 characters")
    private String email;
    
    @Size(max = 20, message = "Phone must not exceed 20 characters")
    private String phone;
    
    // Constructors
    public User() {}
    
    public User(String firstName, String lastName, String email, String phone) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
    }
    
    // Getters and setters
    // toString()
}
```

---

## Database Schema

### H2 In-Memory Database

**Connection Details**:
- **JDBC URL**: `jdbc:h2:mem:testdb;DB_CLOSE_DELAY=-1`
- **Driver**: `org.h2.Driver`
- **Username**: `sa`
- **Password**: (empty string)

### Users Table

```sql
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20)
);
```

**Column Specifications**:

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| `id` | BIGINT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| `first_name` | VARCHAR(50) | NOT NULL | User's first name |
| `last_name` | VARCHAR(50) | NOT NULL | User's last name |
| `email` | VARCHAR(100) | NOT NULL, UNIQUE | User's email address |
| `phone` | VARCHAR(20) | NULL | User's phone number (optional) |

### Sample Data

```sql
INSERT INTO users (first_name, last_name, email, phone) VALUES
    ('John', 'Doe', 'john.doe@example.com', '555-0101'),
    ('Jane', 'Smith', 'jane.smith@example.com', '555-0102'),
    ('Mike', 'Johnson', 'mike.johnson@example.com', '555-0103');
```

### Database Initialization

The database is initialized automatically in the `UserService` constructor:
1. Table creation (if not exists)
2. Sample data insertion
3. Connection pool not required (in-memory)

---

## Dependencies Management

### Maven Dependencies (pom.xml)

#### Project Configuration

```xml
<properties>
    <maven.compiler.source>21</maven.compiler.source>
    <maven.compiler.target>21</maven.compiler.target>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    <spring.version>6.1.0</spring.version>
    <jakarta.servlet.version>6.0.0</jakarta.servlet.version>
    <junit.version>5.10.1</junit.version>
    <mockito.version>5.7.0</mockito.version>
</properties>
```

#### Core Spring Dependencies

```xml
<!-- Spring MVC -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>${spring.version}</version>
</dependency>

<!-- Spring Context -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-context</artifactId>
    <version>${spring.version}</version>
</dependency>

<!-- Spring Web -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-web</artifactId>
    <version>${spring.version}</version>
</dependency>
```

#### Jakarta EE Dependencies

```xml
<!-- Jakarta Servlet API -->
<dependency>
    <groupId>jakarta.servlet</groupId>
    <artifactId>jakarta.servlet-api</artifactId>
    <version>${jakarta.servlet.version}</version>
    <scope>provided</scope>
</dependency>

<!-- Jakarta JSP API -->
<dependency>
    <groupId>jakarta.servlet.jsp</groupId>
    <artifactId>jakarta.servlet.jsp-api</artifactId>
    <version>3.1.0</version>
    <scope>provided</scope>
</dependency>

<!-- Jakarta JSTL API -->
<dependency>
    <groupId>jakarta.servlet.jsp.jstl</groupId>
    <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
    <version>3.0.0</version>
</dependency>

<!-- Jakarta JSTL Implementation -->
<dependency>
    <groupId>org.glassfish.web</groupId>
    <artifactId>jakarta.servlet.jsp.jstl</artifactId>
    <version>3.0.1</version>
</dependency>
```

#### Validation

```xml
<!-- Jakarta Validation API -->
<dependency>
    <groupId>jakarta.validation</groupId>
    <artifactId>jakarta.validation-api</artifactId>
    <version>3.0.2</version>
</dependency>

<!-- Hibernate Validator -->
<dependency>
    <groupId>org.hibernate.validator</groupId>
    <artifactId>hibernate-validator</artifactId>
    <version>8.0.1.Final</version>
</dependency>
```

#### Database

```xml
<!-- H2 Database -->
<dependency>
    <groupId>com.h2database</groupId>
    <artifactId>h2</artifactId>
    <version>2.2.224</version>
</dependency>
```

#### Testing Dependencies

```xml
<!-- JUnit Jupiter API -->
<dependency>
    <groupId>org.junit.jupiter</groupId>
    <artifactId>junit-jupiter-api</artifactId>
    <version>${junit.version}</version>
    <scope>test</scope>
</dependency>

<!-- JUnit Jupiter Engine -->
<dependency>
    <groupId>org.junit.jupiter</groupId>
    <artifactId>junit-jupiter-engine</artifactId>
    <version>${junit.version}</version>
    <scope>test</scope>
</dependency>

<!-- Mockito Core -->
<dependency>
    <groupId>org.mockito</groupId>
    <artifactId>mockito-core</artifactId>
    <version>${mockito.version}</version>
    <scope>test</scope>
</dependency>

<!-- Mockito JUnit Jupiter -->
<dependency>
    <groupId>org.mockito</groupId>
    <artifactId>mockito-junit-jupiter</artifactId>
    <version>${mockito.version}</version>
    <scope>test</scope>
</dependency>

<!-- Spring Test -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-test</artifactId>
    <version>${spring.version}</version>
    <scope>test</scope>
</dependency>
```

---

## Testing Strategy

### Test Pyramid

```
        ┌─────────────────────┐
        │   Manual Tests      │  10%
        │  (End-to-End)      │
        └─────────────────────┘
       ┌──────────────────────────┐
       │  Integration Tests       │  30%
       │  (Controller + MockMvc)  │
       └──────────────────────────┘
    ┌────────────────────────────────┐
    │     Unit Tests                 │  60%
    │  (Service, Model, Validation)  │
    └────────────────────────────────┘
```

### Testing Framework

- **Unit Testing**: JUnit 5 (Jupiter)
- **Mocking**: Mockito
- **MVC Testing**: Spring Test MockMvc
- **Assertions**: JUnit Assertions, Hamcrest
- **Coverage Tool**: JaCoCo Maven Plugin

### Test Coverage Requirements

| Layer | Component | Minimum Coverage | Test Type |
|-------|-----------|------------------|-----------|
| Controller | HomeController | 80% | MockMvc Integration |
| Controller | UserController | 80% | MockMvc Integration |
| Service | UserService | 90% | Unit |
| Model | User | 50% | Unit (getters/setters) |
| **Overall** | **All** | **80%** | **Mixed** |

### Test Scenarios

#### Service Layer Tests

**UserServiceTest.java**:
- ✅ `testGetAllUsers_returnsAllUsers()`
- ✅ `testGetUserById_withValidId_returnsUser()`
- ✅ `testGetUserById_withInvalidId_returnsNull()`
- ✅ `testSave_newUser_insertsUser()`
- ✅ `testSave_existingUser_updatesUser()`
- ✅ `testDeleteUser_withValidId_deletesUser()`
- ✅ `testDeleteUser_withInvalidId_handlesGracefully()`

#### Controller Layer Tests

**HomeControllerTest.java**:
- ✅ `testHome_returnsHomeView()`

**UserControllerTest.java**:
- ✅ `testListUsers_returnsUserListView()`
- ✅ `testShowNewUserForm_returnsFormView()`
- ✅ `testSaveUser_withValidData_redirectsToUserList()`
- ✅ `testSaveUser_withInvalidData_returnsFormWithErrors()`
- ✅ `testEditUser_withValidId_returnsFormWithUser()`
- ✅ `testEditUser_withInvalidId_throwsException()`
- ✅ `testDeleteUser_withValidId_redirectsToUserList()`

### JaCoCo Configuration

```xml
<plugin>
    <groupId>org.jacoco</groupId>
    <artifactId>jacoco-maven-plugin</artifactId>
    <version>0.8.11</version>
    <executions>
        <execution>
            <goals>
                <goal>prepare-agent</goal>
            </goals>
        </execution>
        <execution>
            <id>report</id>
            <phase>test</phase>
            <goals>
                <goal>report</goal>
            </goals>
        </execution>
        <execution>
            <id>check</id>
            <goals>
                <goal>check</goal>
            </goals>
            <configuration>
                <rules>
                    <rule>
                        <element>BUNDLE</element>
                        <limits>
                            <limit>
                                <counter>LINE</counter>
                                <value>COVEREDRATIO</value>
                                <minimum>0.80</minimum>
                            </limit>
                        </limits>
                    </rule>
                </rules>
            </configuration>
        </execution>
    </executions>
</plugin>
```

---

## Build and Deployment

### Build Commands

```bash
# Clean and compile
mvn clean compile

# Run tests
mvn test

# Run tests with coverage
mvn clean test jacoco:report

# Package WAR
mvn clean package

# Skip tests (not recommended)
mvn clean package -DskipTests

# View dependency tree
mvn dependency:tree

# Check for updates
mvn versions:display-dependency-updates
```

### Maven Build Configuration

```xml
<build>
    <finalName>springmvc-demo</finalName>
    <plugins>
        <!-- Maven Compiler Plugin -->
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-compiler-plugin</artifactId>
            <version>3.11.0</version>
            <configuration>
                <source>21</source>
                <target>21</target>
            </configuration>
        </plugin>
        
        <!-- Maven WAR Plugin -->
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-war-plugin</artifactId>
            <version>3.4.0</version>
            <configuration>
                <failOnMissingWebXml>false</failOnMissingWebXml>
            </configuration>
        </plugin>
        
        <!-- Maven Surefire Plugin (for tests) -->
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-surefire-plugin</artifactId>
            <version>3.2.2</version>
        </plugin>
        
        <!-- JaCoCo Coverage -->
        <!-- (See Testing Strategy section) -->
    </plugins>
</build>
```

### Deployment

**Target Containers**:
- Apache Tomcat 10.1+ (Jakarta EE 10)
- Eclipse Jetty 12+ (Jakarta EE 10)
- Any Jakarta EE 10 compatible container

**Deployment Steps**:
1. Build WAR: `mvn clean package`
2. Copy `target/springmvc-demo.war` to Tomcat `webapps/`
3. Start Tomcat: `./bin/startup.sh` (Unix) or `bin\startup.bat` (Windows)
4. Access application: `http://localhost:8080/springmvc-demo/`

**Development Server** (Jetty):
```xml
<plugin>
    <groupId>org.eclipse.jetty</groupId>
    <artifactId>jetty-maven-plugin</artifactId>
    <version>11.0.18</version>
    <configuration>
        <webApp>
            <contextPath>/</contextPath>
        </webApp>
        <httpConnector>
            <port>8080</port>
        </httpConnector>
    </configuration>
</plugin>
```

Run: `mvn jetty:run`

---

## Risk Management

### Identified Risks

| Risk ID | Risk Description | Probability | Impact | Mitigation Strategy |
|---------|------------------|-------------|--------|---------------------|
| R-001 | Validation behavior differences between Struts and Spring | Medium | Medium | Use Jakarta validation annotations, test all validation scenarios |
| R-002 | View rendering issues after Tiles removal | Medium | Medium | Create comprehensive layout tests, verify all pages manually |
| R-003 | Missing dependencies or version conflicts | Low | High | Use dependency management, test build frequently |
| R-004 | Database initialization issues | Low | Medium | Test service initialization in tests, verify sample data |
| R-005 | Flash attributes not working in redirects | Low | Low | Test redirect scenarios, use RedirectAttributes correctly |
| R-006 | Test coverage not reaching 80% | Medium | Medium | Write tests incrementally, use coverage reports to identify gaps |
| R-007 | Build failures due to Java 21 compatibility | Low | High | Test compile early, use compatible library versions |
| R-008 | Form binding issues with nested properties | Low | Medium | Test form submission thoroughly, use proper ModelAttribute |

### Risk Mitigation Actions

#### R-001: Validation Differences
- **Action**: Implement validation early in Phase 2
- **Verification**: Create comprehensive validation tests
- **Fallback**: Add custom validators if needed

#### R-002: View Rendering Issues
- **Action**: Create layout structure first in Phase 3
- **Verification**: Manual testing of all pages
- **Fallback**: Simplify layout if JSP includes cause issues

#### R-003: Dependency Conflicts
- **Action**: Update dependencies one-by-one
- **Verification**: Run `mvn clean compile` after each change
- **Fallback**: Use Spring BOM for version management

#### R-006: Test Coverage
- **Action**: Write tests alongside implementation
- **Verification**: Run coverage after each component
- **Fallback**: Add more unit tests for low-coverage areas

---

## Progress Tracking

### Progress Checklist (progress.md)

Create `progress.md` file to track migration status:

```markdown
# Spring MVC Migration Progress

## Phase 1: Foundation Setup
- [ ] Remove Struts dependencies
- [ ] Add Spring MVC dependencies
- [ ] Update Java version to 21
- [ ] Create WebMvcConfig
- [ ] Update web.xml
- [ ] Verify: mvn clean compile

## Phase 2: Backend Migration
- [ ] Migrate User model
- [ ] Convert UserService to Spring bean
- [ ] Create HomeController
- [ ] Create UserController - list
- [ ] Create UserController - create
- [ ] Create UserController - edit
- [ ] Create UserController - delete
- [ ] Verify: All endpoints registered

## Phase 3: View Migration
- [ ] Create layout components
- [ ] Create home.jsp
- [ ] Create user-list.jsp
- [ ] Create user-form.jsp
- [ ] Remove all Struts tags
- [ ] Verify: All pages render

## Phase 4: Testing
- [ ] Create UserServiceTest
- [ ] Create HomeControllerTest
- [ ] Create UserControllerTest
- [ ] Achieve 80% coverage
- [ ] Verify: mvn test passes

## Phase 5: Verification
- [ ] Build verification
- [ ] Manual testing complete
- [ ] Code cleanup
- [ ] Documentation updated
- [ ] Verify: mvn clean package
```

### Completion Criteria

Migration is complete when all items below are checked:

- ✅ Phase 1 checklist 100% complete
- ✅ Phase 2 checklist 100% complete
- ✅ Phase 3 checklist 100% complete
- ✅ Phase 4 checklist 100% complete
- ✅ Phase 5 checklist 100% complete
- ✅ All 12 user stories implemented
- ✅ Test coverage ≥ 80%
- ✅ `mvn clean package` succeeds
- ✅ Application deploys and runs successfully
- ✅ No Struts or Tiles dependencies remain

---

## Appendix

### Useful Maven Commands

```bash
# Display effective POM
mvn help:effective-pom

# List all dependencies
mvn dependency:list

# Check for dependency conflicts
mvn dependency:analyze

# Generate project site
mvn site

# Clean local repository cache
mvn dependency:purge-local-repository
```

### Troubleshooting Guide

**Issue**: Build fails with "package jakarta.servlet does not exist"  
**Solution**: Ensure Jakarta Servlet API is in dependencies with `provided` scope

**Issue**: Views not resolving (404 errors)  
**Solution**: Check ViewResolver prefix/suffix, verify JSP files are in `/WEB-INF/jsp/`

**Issue**: Form validation not working  
**Solution**: Ensure Hibernate Validator is in dependencies, check @Valid annotation

**Issue**: Flash attributes not persisting across redirects  
**Solution**: Use `RedirectAttributes.addFlashAttribute()`, not `Model.addAttribute()`

**Issue**: Tests failing with "No qualifying bean"  
**Solution**: Use `@MockBean` in tests, ensure proper context configuration

---

## Document Metadata

| Property | Value |
|----------|-------|
| **Version** | 1.0 |
| **Created** | 2025-12-02 |
| **Author** | Migration Planning Agent |
| **Status** | Ready for Implementation |
| **Next Step** | STEP05 - Create Tasks |

---

**End of Implementation Plan**
