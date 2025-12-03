# Implementation Plan: User Management Module - Spring MVC Migration

**Date**: December 3, 2025  
**Spec**: [User Management Specification](specs.md)  
**Status**: Ready for Implementation

---

## Summary

This plan outlines the migration of User management functionality from Struts 2 to Spring MVC. The scope includes Home page, User CRUD operations (list, create, edit, delete), and Apache Tiles layout integration. The migration involves converting Struts Actions to Spring Controllers, replacing Struts tags with Spring Form tags and JSTL, updating configuration files, and implementing Spring-based service layer with dependency injection.

**Primary Goal**: Create a functionally equivalent Spring MVC implementation that maintains existing behavior while following Spring best practices.

**Technical Approach**: 
- Convert Struts 2 Actions → Spring MVC `@Controller` classes
- Migrate Struts tags → Spring Form tags and JSTL in JSP files
- Replace singleton UserService → Spring `@Service` with dependency injection
- Maintain Apache Tiles integration with Spring configuration
- Use H2 in-memory database with Spring JDBC or JPA
- Implement Spring validation framework for form validation
- Follow Post-Redirect-Get pattern for state-changing operations

---

## Technical Context

**Language/Version**: Java 21  
**Primary Framework**: Spring MVC 6.x (Spring Framework)  
**View Technology**: JSP with Spring Form tags, JSTL, Apache Tiles  
**Storage**: H2 in-memory database (JDBC URL: `jdbc:h2:mem:testdb`)  
**Data Access**: Spring JdbcTemplate (recommended) or Spring Data JPA  
**Testing**: JUnit 5, Mockito, Spring Test (target: 80% coverage)  
**Build Tool**: Maven 3.x  
**Target Platform**: Apache Tomcat 7+ (WAR deployment)  
**Package Structure**: `com.example.newapp.*` (new application namespace)  
**Performance Goals**: Page load < 2 seconds, form submission < 1 second  
**Constraints**: Must maintain feature parity with Struts 2 reference application  
**Scale/Scope**: 6 pages (home, user list, user form × 2, header, footer, menu), 2 controllers, 1 service, 1 entity

---

## Constitution Check

*GATE: Must pass before implementation. Based on project guidelines.*

### ✅ Framework Compliance
- **Requirement**: Use Spring MVC with Jakarta namespace
- **Status**: PASS - Plan uses Spring MVC 6.x with Jakarta EE 9+ namespace
- **Evidence**: Spring MVC configuration, Spring Form tags, Jakarta servlet API

### ✅ Java Version
- **Requirement**: Java 21 compatibility
- **Status**: PASS - All dependencies compatible with Java 21
- **Evidence**: Maven compiler plugin configured for Java 21

### ✅ View Technology
- **Requirement**: JSP with Spring Form tags and JSTL
- **Status**: PASS - Plan includes JSP migration from Struts tags to Spring Form tags
- **Evidence**: JSP conversion tasks, Spring Form tag library

### ✅ Package Structure
- **Requirement**: Use `com.example.newapp.*` namespace
- **Status**: PASS - All new code uses modern package structure
- **Evidence**: Controller, service, model package definitions

### ✅ Testing Requirements
- **Requirement**: JUnit 5, Mockito, 80% coverage minimum
- **Status**: PASS - Testing strategy includes unit and integration tests
- **Evidence**: Test dependencies, coverage goals

### ✅ No Struts Dependencies
- **Requirement**: Zero Struts 2 dependencies in new application
- **Status**: PASS - All Struts dependencies removed, Spring alternatives used
- **Evidence**: Maven POM dependencies list

### ✅ Configuration Approach
- **Requirement**: Java-based configuration preferred, XML where necessary
- **Status**: PASS - Spring configuration classes with XML for Tiles
- **Evidence**: WebMvcConfig, Tiles configuration

---

## Project Structure

### Documentation (this feature)

```text
specs/user/
├── plan.md                                    # This file
├── specs.md                                   # Feature specification (completed)
├── RefProject-User-Implementation-Analysis.md # Reference analysis (completed)
├── RefProject-User-Implementation-FileRef.json # Reference file map (completed)
└── tasks.md                                   # Phase 2 output (to be created)
```

### Source Code Structure

```text
springmvcnewapp/
├── pom.xml                                    # Maven configuration (update)
├── src/
│   ├── main/
│   │   ├── java/com/example/newapp/
│   │   │   ├── config/
│   │   │   │   ├── WebMvcConfig.java         # Spring MVC configuration
│   │   │   │   ├── TilesConfig.java          # Tiles 3 configuration
│   │   │   │   └── DataSourceConfig.java     # H2 DataSource configuration
│   │   │   ├── controller/
│   │   │   │   ├── HomeController.java       # Home page controller
│   │   │   │   └── UserController.java       # User CRUD controller
│   │   │   ├── model/
│   │   │   │   └── User.java                 # User entity/domain object
│   │   │   ├── service/
│   │   │   │   ├── UserService.java          # Service interface
│   │   │   │   └── UserServiceImpl.java      # Service implementation
│   │   │   ├── repository/ (if using JPA)
│   │   │   │   └── UserRepository.java       # JPA repository (optional)
│   │   │   ├── dao/ (if using JdbcTemplate)
│   │   │   │   ├── UserDao.java              # DAO interface
│   │   │   │   └── UserDaoImpl.java          # DAO implementation
│   │   │   └── validator/
│   │   │       └── UserValidator.java        # Custom validation logic
│   │   ├── resources/
│   │   │   └── application.properties        # Application configuration
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── web.xml                    # Servlet configuration
│   │       │   ├── tiles.xml                  # Tiles definitions (reused)
│   │       │   └── jsp/
│   │       │       ├── layout/
│   │       │       │   ├── base-layout.jsp   # Base Tiles template
│   │       │       │   ├── header.jsp         # Header component
│   │       │       │   ├── menu.jsp           # Navigation menu
│   │       │       │   └── footer.jsp         # Footer component
│   │       │       └── pages/
│   │       │           ├── home.jsp           # Home page
│   │       │           ├── user-list.jsp      # User list page
│   │       │           └── user-form.jsp      # User create/edit form
│   │       └── resources/
│   │           └── css/
│   │               └── styles.css             # External CSS (optional)
│   └── test/
│       └── java/com/example/newapp/
│           ├── controller/
│           │   ├── HomeControllerTest.java    # Home controller tests
│           │   └── UserControllerTest.java    # User controller tests
│           ├── service/
│           │   └── UserServiceTest.java       # Service layer tests
│           ├── dao/
│           │   └── UserDaoTest.java           # DAO layer tests
│           └── integration/
│               └── UserIntegrationTest.java   # End-to-end tests
```

**Structure Decision**: 
- Single web application with clear separation of concerns (Controller, Service, DAO/Repository, Model)
- Package structure follows Spring MVC best practices
- View layer uses JSP with Apache Tiles for layout composition
- Configuration uses Java-based approach with XML for Tiles definitions
- Test structure mirrors source structure for easy navigation

---

## Complexity Tracking

> No Constitution violations requiring justification. All requirements align with guidelines.

---

## Phase 0: Research & Technical Decisions

### Research Topics

#### 1. Data Access Strategy

**Decision**: Use Spring JdbcTemplate (recommended)

**Rationale**:
- Lightweight and simple for CRUD operations
- Direct control over SQL queries
- Minimal learning curve from reference JDBC implementation
- No entity mapping complexity
- Better for small-scale application with simple data model

**Alternative Considered**: Spring Data JPA
- More abstraction and boilerplate reduction
- Automatic query generation
- Rejected because: Overkill for single-entity CRUD, adds complexity, H2 in-memory doesn't require ORM features

#### 2. Validation Approach

**Decision**: Use Spring Validation with JSR-303 annotations

**Rationale**:
- Industry standard for Java validation
- Clean separation of validation logic from business logic
- Automatic binding with Spring Form tags
- Easy error message customization
- Annotation-based (declarative)

**Implementation**:
```java
public class User {
    @NotBlank(message = "First name is required")
    @Size(max = 50, message = "First name must not exceed 50 characters")
    private String firstName;
    
    @Email(message = "Please enter a valid email address")
    @NotBlank(message = "Email is required")
    private String email;
}
```

#### 3. Tiles Integration with Spring

**Decision**: Use Spring Tiles 3 integration (tiles-extras)

**Rationale**:
- Maintains existing Tiles definitions from reference project
- Seamless integration with Spring MVC
- No need to rewrite layout templates
- TilesViewResolver handles view resolution automatically

**Configuration Approach**:
- Java-based `TilesConfigurer` bean
- Existing `tiles.xml` definitions reused
- ViewResolver chain: Tiles → JSP

#### 4. Transaction Management

**Decision**: Use Spring declarative transactions with `@Transactional`

**Rationale**:
- Automatic transaction demarcation
- Rollback on runtime exceptions
- No need for manual connection management
- Service layer is natural transaction boundary

**Implementation**:
```java
@Service
@Transactional
public class UserServiceImpl implements UserService {
    // All public methods are transactional
}
```

#### 5. Error Handling Strategy

**Decision**: Use Spring's BindingResult and RedirectAttributes

**Rationale**:
- Spring Form tags automatically display field errors
- BindingResult captures validation errors
- RedirectAttributes preserves messages across redirects (PRG pattern)
- Clean separation from business logic

**Pattern**:
```java
@PostMapping("/save")
public String save(@Valid User user, BindingResult result, RedirectAttributes redirectAttrs) {
    if (result.hasErrors()) {
        return "userForm"; // Return to form with errors
    }
    userService.save(user);
    redirectAttrs.addFlashAttribute("message", "User saved successfully");
    return "redirect:/users/list";
}
```

#### 6. URL Mapping Strategy

**Decision**: RESTful-style mappings with backward compatibility considerations

**Primary URLs** (RESTful):
- `GET /` → Home page
- `GET /users/list` → User list
- `GET /users/form` → New user form
- `GET /users/edit/{id}` → Edit user form
- `POST /users/save` → Save user (create/update)
- `GET /users/delete/{id}` → Delete user (with confirmation)

**Backward Compatibility** (optional redirects):
- `/index.action` → redirect to `/`
- `/user-list.action` → redirect to `/users/list`
- `/user-form.action` → redirect to `/users/form`

**Rationale**:
- RESTful conventions improve clarity
- Path variables for resource IDs
- Separate mappings for different HTTP methods
- Optional backward compatibility for gradual migration

---

## Phase 1: Design & Contracts

### Data Model

See `data-model.md` for detailed entity definitions.

**User Entity**:
```java
package com.example.newapp.model;

import jakarta.validation.constraints.*;
import java.io.Serializable;

public class User implements Serializable {
    private Long id;
    
    @NotBlank(message = "First name is required")
    @Size(max = 50, message = "First name must not exceed 50 characters")
    private String firstName;
    
    @NotBlank(message = "Last name is required")
    @Size(max = 50, message = "Last name must not exceed 50 characters")
    private String lastName;
    
    @NotBlank(message = "Email is required")
    @Email(message = "Please enter a valid email address")
    @Size(max = 100, message = "Email must not exceed 100 characters")
    private String email;
    
    @Size(max = 20, message = "Phone must not exceed 20 characters")
    private String phone;
    
    // Constructors, getters, setters, toString
}
```

### API Contracts (Controller Methods)

See `contracts/` directory for detailed API specifications.

#### HomeController

```java
@Controller
public class HomeController {
    
    /**
     * Display home page
     * URL: GET /
     * View: home (Tiles definition)
     */
    @GetMapping("/")
    public String home() {
        return "home";
    }
}
```

#### UserController

```java
@Controller
@RequestMapping("/users")
public class UserController {
    
    private final UserService userService;
    
    @Autowired
    public UserController(UserService userService) {
        this.userService = userService;
    }
    
    /**
     * Display list of all users
     * URL: GET /users/list
     * View: userList (Tiles definition)
     * Model: users (List<User>)
     */
    @GetMapping("/list")
    public String list(Model model) {
        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "userList";
    }
    
    /**
     * Display empty form for new user
     * URL: GET /users/form
     * View: userForm (Tiles definition)
     * Model: user (empty User object)
     */
    @GetMapping("/form")
    public String showForm(Model model) {
        model.addAttribute("user", new User());
        return "userForm";
    }
    
    /**
     * Display form for editing existing user
     * URL: GET /users/edit/{id}
     * View: userForm (Tiles definition)
     * Model: user (populated User object)
     * Error: If user not found, add error and redirect to list
     */
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, RedirectAttributes redirectAttrs) {
        User user = userService.getUserById(id);
        if (user == null) {
            redirectAttrs.addFlashAttribute("error", "User not found with ID: " + id);
            return "redirect:/users/list";
        }
        model.addAttribute("user", user);
        return "userForm";
    }
    
    /**
     * Save user (create or update)
     * URL: POST /users/save
     * Form: user (User object with validation)
     * Success: Redirect to /users/list with success message
     * Validation Error: Return to userForm with field errors
     */
    @PostMapping("/save")
    public String save(@Valid @ModelAttribute("user") User user, 
                       BindingResult result, 
                       RedirectAttributes redirectAttrs) {
        if (result.hasErrors()) {
            return "userForm";
        }
        
        try {
            userService.save(user);
            String message = (user.getId() == null) 
                ? "User created successfully!" 
                : "User updated successfully!";
            redirectAttrs.addFlashAttribute("message", message);
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Error saving user: " + e.getMessage());
        }
        
        return "redirect:/users/list";
    }
    
    /**
     * Delete user by ID
     * URL: GET /users/delete/{id}
     * Success: Redirect to /users/list with success message
     * Error: If user not found or delete fails, add error message
     */
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttrs) {
        try {
            userService.deleteUser(id);
            redirectAttrs.addFlashAttribute("message", "User deleted successfully!");
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Error deleting user: " + e.getMessage());
        }
        return "redirect:/users/list";
    }
}
```

### Service Layer Contract

```java
public interface UserService {
    List<User> getAllUsers();
    User getUserById(Long id);
    void save(User user);
    void deleteUser(Long id);
}

@Service
@Transactional
public class UserServiceImpl implements UserService {
    
    private final UserDao userDao; // or UserRepository if using JPA
    
    @Autowired
    public UserServiceImpl(UserDao userDao) {
        this.userDao = userDao;
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<User> getAllUsers() {
        return userDao.findAll();
    }
    
    @Override
    @Transactional(readOnly = true)
    public User getUserById(Long id) {
        return userDao.findById(id);
    }
    
    @Override
    public void save(User user) {
        if (user.getId() == null) {
            userDao.insert(user);
        } else {
            userDao.update(user);
        }
    }
    
    @Override
    public void deleteUser(Long id) {
        userDao.delete(id);
    }
}
```

### Data Access Layer Contract (JdbcTemplate)

```java
public interface UserDao {
    List<User> findAll();
    User findById(Long id);
    void insert(User user);
    void update(User user);
    void delete(Long id);
}

@Repository
public class UserDaoImpl implements UserDao {
    
    private final JdbcTemplate jdbcTemplate;
    
    @Autowired
    public UserDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }
    
    @Override
    public List<User> findAll() {
        String sql = "SELECT * FROM users ORDER BY id";
        return jdbcTemplate.query(sql, new UserRowMapper());
    }
    
    @Override
    public User findById(Long id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, new UserRowMapper(), id);
    }
    
    @Override
    public void insert(User user) {
        String sql = "INSERT INTO users (first_name, last_name, email, phone) VALUES (?, ?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, user.getFirstName());
            ps.setString(2, user.getLastName());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhone());
            return ps;
        }, keyHolder);
        user.setId(keyHolder.getKey().longValue());
    }
    
    @Override
    public void update(User user) {
        String sql = "UPDATE users SET first_name = ?, last_name = ?, email = ?, phone = ? WHERE id = ?";
        jdbcTemplate.update(sql, user.getFirstName(), user.getLastName(), 
                           user.getEmail(), user.getPhone(), user.getId());
    }
    
    @Override
    public void delete(Long id) {
        String sql = "DELETE FROM users WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
    
    private static class UserRowMapper implements RowMapper<User> {
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user = new User();
            user.setId(rs.getLong("id"));
            user.setFirstName(rs.getString("first_name"));
            user.setLastName(rs.getString("last_name"));
            user.setEmail(rs.getString("email"));
            user.setPhone(rs.getString("phone"));
            return user;
        }
    }
}
```

---

## Phase 2: Implementation Phases

### Phase 2.1: Maven Dependencies & Configuration

**Objective**: Update POM and configuration files for Spring MVC

**Tasks**:
1. Update `pom.xml`:
   - Remove Struts 2 dependencies (struts2-core, struts2-convention-plugin, struts2-tiles-plugin)
   - Add Spring MVC dependencies (spring-webmvc, spring-context, spring-jdbc)
   - Add Spring Tiles integration (tiles-extras, tiles-jsp)
   - Add validation dependencies (hibernate-validator, jakarta.validation-api)
   - Update servlet API to Jakarta namespace (jakarta.servlet-api)
   - Add testing dependencies (spring-test, junit-jupiter, mockito)
   - Configure Maven compiler plugin for Java 21

2. Create `application.properties`:
   - H2 database configuration
   - Datasource settings
   - Logging configuration

3. Update `web.xml`:
   - Remove Struts filter configuration
   - Add Spring DispatcherServlet configuration
   - Configure Tiles listener (if needed)
   - Set welcome file to index.jsp or redirect

**Success Criteria**: 
- Maven dependencies resolve without conflicts
- Project structure compiles with Spring MVC
- No Struts dependencies remain

**Verification**: `mvn clean compile` succeeds

---

### Phase 2.2: Spring Configuration Classes

**Objective**: Create Java-based Spring MVC configuration

**Tasks**:
1. Create `WebMvcConfig.java`:
   - Enable Spring MVC with `@EnableWebMvc`
   - Configure ViewResolver bean (TilesViewResolver)
   - Configure resource handlers for static content
   - Configure message source for error messages
   - Add validation support

2. Create `TilesConfig.java`:
   - Configure TilesConfigurer bean
   - Set Tiles definitions location (/WEB-INF/tiles.xml)
   - Configure Tiles view preparer

3. Create `DataSourceConfig.java`:
   - Configure H2 DataSource bean
   - Configure JdbcTemplate bean
   - Enable transaction management with `@EnableTransactionManagement`
   - Create database initialization script (schema.sql, data.sql)

4. Create `RootConfig.java`:
   - Component scan for service and DAO packages
   - Property source configuration

**Success Criteria**:
- All Spring beans are properly configured
- Tiles integration works with Spring MVC
- DataSource connects to H2 successfully
- Component scanning finds all annotated classes

**Verification**: 
- `mvn clean compile` succeeds
- Spring context loads without errors (test with simple controller)

---

### Phase 2.3: Model Layer

**Objective**: Create User entity with validation annotations

**Tasks**:
1. Create `User.java` in `com.example.newapp.model`:
   - Add all fields (id, firstName, lastName, email, phone)
   - Add JSR-303 validation annotations
   - Implement Serializable
   - Add constructors (default, all-fields)
   - Add getters/setters
   - Override toString() for debugging

2. Create test `UserTest.java`:
   - Test validation annotations
   - Test getters/setters
   - Test constructors

**Success Criteria**:
- User model compiles without errors
- Validation annotations are correct
- All tests pass

**Verification**: `mvn clean test -Dtest=UserTest`

---

### Phase 2.4: Data Access Layer (DAO)

**Objective**: Create DAO layer with Spring JdbcTemplate

**Tasks**:
1. Create `UserDao.java` interface:
   - Define CRUD method signatures
   - Add JavaDoc documentation

2. Create `UserDaoImpl.java`:
   - Implement all DAO methods using JdbcTemplate
   - Create UserRowMapper inner class
   - Handle exceptions appropriately
   - Add `@Repository` annotation

3. Create database initialization scripts:
   - `schema.sql`: CREATE TABLE users
   - `data.sql`: INSERT sample data (John Doe, Jane Smith, Mike Johnson)

4. Create test `UserDaoTest.java`:
   - Test all CRUD operations
   - Use embedded H2 for testing
   - Test edge cases (null ID, non-existent user)

**Success Criteria**:
- DAO compiles and connects to H2
- All CRUD operations work correctly
- Sample data loads on startup
- All DAO tests pass

**Verification**: `mvn clean test -Dtest=UserDaoTest`

---

### Phase 2.5: Service Layer

**Objective**: Create service layer with business logic and transactions

**Tasks**:
1. Create `UserService.java` interface:
   - Define service method signatures
   - Add JavaDoc documentation

2. Create `UserServiceImpl.java`:
   - Implement all service methods
   - Add `@Service` and `@Transactional` annotations
   - Inject UserDao via constructor
   - Add business logic (if any)
   - Handle exceptions and convert to appropriate types

3. Create test `UserServiceTest.java`:
   - Mock UserDao using Mockito
   - Test all service methods
   - Test transaction behavior
   - Test error handling

**Success Criteria**:
- Service layer compiles without errors
- Transactions work correctly
- Dependency injection works
- All service tests pass

**Verification**: `mvn clean test -Dtest=UserServiceTest`

---

### Phase 2.6: Controller Layer

**Objective**: Create Spring MVC controllers

**Tasks**:
1. Create `HomeController.java`:
   - Add `@Controller` annotation
   - Implement home page mapping (GET /)
   - Return "home" Tiles view name

2. Create `UserController.java`:
   - Add `@Controller` and `@RequestMapping("/users")` annotations
   - Inject UserService via constructor
   - Implement list() method (GET /users/list)
   - Implement showForm() method (GET /users/form)
   - Implement edit() method (GET /users/edit/{id})
   - Implement save() method (POST /users/save)
   - Implement delete() method (GET /users/delete/{id})
   - Add proper error handling and messages

3. Create test `HomeControllerTest.java`:
   - Test home page mapping
   - Verify view name returned

4. Create test `UserControllerTest.java`:
   - Mock UserService
   - Test all controller methods
   - Test validation scenarios
   - Test error handling
   - Use MockMvc for request/response testing

**Success Criteria**:
- Controllers compile without errors
- Request mappings are correct
- Model attributes are properly set
- Validation works correctly
- All controller tests pass

**Verification**: `mvn clean test -Dtest=*ControllerTest`

---

### Phase 2.7: View Layer - Tiles Configuration

**Objective**: Reuse and adapt Tiles configuration for Spring MVC

**Tasks**:
1. Copy `tiles.xml` from reference project:
   - Keep existing Tiles definitions (baseLayout, home, userList, userForm)
   - Verify paths to JSP files match new structure
   - No changes needed if structure is same

2. Verify Tiles layout files exist:
   - `/WEB-INF/jsp/layout/base-layout.jsp`
   - `/WEB-INF/jsp/layout/header.jsp`
   - `/WEB-INF/jsp/layout/menu.jsp`
   - `/WEB-INF/jsp/layout/footer.jsp`

**Success Criteria**:
- Tiles configuration is valid XML
- All JSP paths are correct
- Tiles definitions load without errors

**Verification**: Application starts without Tiles errors

---

### Phase 2.8: View Layer - JSP Layout Components

**Objective**: Convert layout JSP files from Struts to Spring

**Tasks**:
1. Create `base-layout.jsp`:
   - Keep Tiles structure (header, menu, body, footer)
   - Update tag libraries (remove Struts, add Spring/JSTL)
   - Verify HTML structure and styles

2. Create `header.jsp`:
   - Remove Struts tags (`<s:*>`)
   - Use JSTL and EL expressions
   - Keep styling and structure from reference

3. Create `menu.jsp`:
   - Convert `<s:a action="...">` to `<c:url value="...">` with `<a href>`
   - Update action URLs to Spring MVC mappings:
     - index → /
     - user-list → /users/list
     - user-form → /users/form
   - Keep styling and icons

4. Create `footer.jsp`:
   - Remove Struts tags
   - Use static HTML/JSTL
   - Keep content from reference

**Success Criteria**:
- All layout components render correctly
- No Struts tags remain
- Navigation links work with Spring controllers
- Styling is preserved

**Verification**: Visual inspection after deploying application

---

### Phase 2.9: View Layer - Home Page

**Objective**: Convert home page JSP from Struts to Spring

**Tasks**:
1. Create `/WEB-INF/jsp/pages/home.jsp`:
   - Copy content from reference `home.jsp`
   - Replace `<s:a action="...">` with `<c:url>` or Spring `<form:form>` where needed
   - Update URLs to Spring MVC patterns
   - Use `${...}` EL expressions instead of `<s:property>`
   - Keep welcome message, feature list, quick start section
   - Preserve styling

**Success Criteria**:
- Home page displays correctly
- Navigation links work
- No Struts tags remain
- Layout is consistent with reference

**Verification**: Access http://localhost:8080/ and verify rendering

---

### Phase 2.10: View Layer - User List Page

**Objective**: Convert user list JSP from Struts to Spring

**Tasks**:
1. Create `/WEB-INF/jsp/pages/user-list.jsp`:
   - Replace `<s:if>` with `<c:if>`
   - Replace `<s:iterator>` with `<c:forEach>`
   - Replace `<s:property value="#user.id">` with `${user.id}`
   - Convert action links:
     - `<s:a action="editUser">` → `<a href="<c:url value='/users/edit/${user.id}'/>">`
     - `<s:a action="deleteUser">` → `<a href="<c:url value='/users/delete/${user.id}'/>">`
   - Keep table structure and styling
   - Add confirmation dialog for delete (JavaScript)

2. Add message display:
   - Check for `${message}` and `${error}` flash attributes
   - Display with appropriate styling

**Success Criteria**:
- User list displays all users correctly
- Table columns render properly
- Edit and Delete links work
- Delete confirmation appears
- Messages display after operations
- Empty state shows when no users

**Verification**: 
- Access http://localhost:8080/users/list
- Verify user data displays
- Test edit and delete links

---

### Phase 2.11: View Layer - User Form Page

**Objective**: Convert user form JSP from Struts to Spring Form tags

**Tasks**:
1. Create `/WEB-INF/jsp/pages/user-form.jsp`:
   - Replace `<s:form action="saveUser">` with `<form:form action="/users/save" modelAttribute="user" method="post">`
   - Replace `<s:hidden name="user.id">` with `<form:hidden path="id"/>`
   - Replace `<s:textfield name="user.firstName">` with `<form:input path="firstName" .../>`
   - Add Spring Form tag library: `<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>`
   - Use `<form:errors path="firstName"/>` for field errors
   - Keep form structure, labels, styling
   - Add Cancel button: `<a href="<c:url value='/users/list'/>">Cancel</a>`

2. Handle create vs edit mode:
   - Use `<c:if test="${user.id != null}">` to show "Edit User" vs "Add New User"
   - Pre-fill form fields automatically via Spring model binding

**Success Criteria**:
- Form renders correctly for both create and edit modes
- Spring Form tags bind to User model
- Validation errors display below fields
- Required fields are marked
- Save button submits form
- Cancel button returns to list
- Form styling matches reference

**Verification**:
- Access http://localhost:8080/users/form (create mode)
- Access http://localhost:8080/users/edit/1 (edit mode)
- Submit with invalid data and verify errors display
- Submit with valid data and verify success

---

### Phase 2.12: Integration Testing

**Objective**: Create end-to-end integration tests

**Tasks**:
1. Create `UserIntegrationTest.java`:
   - Use `@SpringBootTest` or Spring Test context
   - Test complete user flows:
     - Create user → Verify in database
     - List users → Verify all displayed
     - Edit user → Verify changes saved
     - Delete user → Verify removed
   - Test validation scenarios
   - Test error scenarios (non-existent ID)

2. Verify all user stories:
   - User Story 1: View home page
   - User Story 2: View user list
   - User Story 3: Create user
   - User Story 4: Edit user
   - User Story 5: Delete user
   - User Story 6: Navigate through app

**Success Criteria**:
- All integration tests pass
- All user stories are verified
- End-to-end flows work correctly

**Verification**: `mvn clean test -Dtest=*IntegrationTest`

---

### Phase 2.13: Code Coverage & Quality

**Objective**: Achieve 80% test coverage and ensure code quality

**Tasks**:
1. Run JaCoCo coverage report:
   - Execute: `mvn clean test jacoco:report`
   - Review report: `target/site/jacoco/index.html`
   - Identify uncovered areas

2. Add missing tests to reach 80% coverage:
   - Focus on controller and service layers
   - Add edge case tests
   - Test error handling paths

3. Code quality checks:
   - Review for code smells
   - Ensure consistent naming conventions
   - Add JavaDoc for public APIs
   - Remove unused imports and code

**Success Criteria**:
- Test coverage ≥ 80%
- All critical paths tested
- Code passes quality review

**Verification**: `mvn jacoco:check` passes

---

### Phase 2.14: Final Verification & Documentation

**Objective**: Verify complete migration and document results

**Tasks**:
1. Full build and deploy:
   - Execute: `mvn clean package`
   - Deploy WAR to Tomcat
   - Start application
   - Access: http://localhost:8080/

2. Manual testing checklist:
   - [ ] Home page loads and displays correctly
   - [ ] Navigation menu works (Home, User List, Add User)
   - [ ] User list displays all users
   - [ ] Create user form works (valid and invalid data)
   - [ ] Edit user form pre-fills data and saves changes
   - [ ] Delete user prompts confirmation and removes user
   - [ ] Error messages display correctly
   - [ ] Success messages display after operations
   - [ ] Layout is consistent across pages
   - [ ] No console errors or warnings

3. Compare with reference application:
   - Side-by-side functionality check
   - Verify feature parity
   - Note any differences

4. Update documentation:
   - Create `MIGRATION_SUMMARY.md`
   - Document all changes made
   - List files created/modified
   - Note any deviations from reference
   - Add deployment instructions

**Success Criteria**:
- Application deploys successfully
- All manual tests pass
- Feature parity with reference app achieved
- Documentation is complete

**Verification**: Manual testing and review

---

## Phase 3: Tasks Breakdown

**Note**: Detailed task list will be generated in Phase 3 using `/speckit.tasks` command.

The tasks will include:
- Specific file paths for each task
- Task dependencies and ordering
- Estimated effort per task
- Acceptance criteria per task
- Links to user stories

---

## Dependencies and Prerequisites

### Required Before Implementation

1. **Development Environment**:
   - Java 21 JDK installed
   - Maven 3.x installed
   - Apache Tomcat 7+ available
   - IDE configured (IntelliJ IDEA, Eclipse, or VS Code)

2. **Knowledge Requirements**:
   - Spring MVC framework basics
   - Spring Form tags and JSTL
   - Apache Tiles concepts
   - Maven project structure
   - JUnit 5 and Mockito

3. **Reference Materials**:
   - Struts 2 reference application (struts-demo workspace)
   - Analysis documents (RefProject-User-Implementation-Analysis.md)
   - File reference (RefProject-User-Implementation-FileRef.json)
   - Spring MVC documentation
   - Spring Tiles integration guide

### External Dependencies (Maven)

- Spring Framework 6.x (spring-webmvc, spring-context, spring-jdbc, spring-test)
- Jakarta Servlet API 5.x
- Jakarta Validation API 3.x
- Hibernate Validator 8.x
- Apache Tiles 3.x (tiles-core, tiles-jsp, tiles-extras)
- H2 Database (in-memory mode)
- JSTL 3.x
- JUnit Jupiter 5.x
- Mockito 5.x
- JaCoCo Maven Plugin

---

## Risk Mitigation Strategies

### Risk 1: Spring Form Tag Binding Issues
**Mitigation**: 
- Test form binding early with simple examples
- Use Spring Form tag reference documentation
- Ensure `modelAttribute` matches controller model key exactly

### Risk 2: Tiles View Resolution Conflicts
**Mitigation**:
- Configure TilesViewResolver with correct order
- Test Tiles rendering in isolation before full integration
- Keep Tiles definitions simple and matching reference structure

### Risk 3: Transaction Management Issues
**Mitigation**:
- Start with simple `@Transactional` on service layer
- Test transaction rollback explicitly
- Monitor database connections in H2 console

### Risk 4: Validation Not Working
**Mitigation**:
- Verify hibernate-validator dependency is present
- Check `@Valid` annotation is on controller parameter
- Ensure BindingResult immediately follows validated parameter
- Test validation independently before integration

### Risk 5: Test Coverage Falling Short
**Mitigation**:
- Write tests alongside production code (TDD approach)
- Focus on critical paths first (happy path + error cases)
- Use integration tests to boost coverage
- Review coverage report regularly during development

---

## Success Metrics

### Functional Completeness
- ✅ All 6 user stories implemented and tested
- ✅ All 35 functional requirements satisfied
- ✅ All acceptance scenarios pass

### Technical Quality
- ✅ Zero Struts dependencies in final build
- ✅ Code compiles without warnings
- ✅ Test coverage ≥ 80%
- ✅ All tests pass (unit + integration)
- ✅ Application deploys successfully to Tomcat

### Performance
- ✅ Page load time < 2 seconds
- ✅ Form submission response < 1 second
- ✅ No memory leaks detected
- ✅ Handles 50 concurrent users

### User Experience
- ✅ Visual parity with reference application
- ✅ All navigation links work correctly
- ✅ Error messages are clear and helpful
- ✅ Success messages appear after operations
- ✅ Layout is consistent across all pages

---

## Next Steps

1. Review this plan with stakeholders
2. Execute Phase 2 implementation sequentially
3. Run `/speckit.tasks` to generate detailed task breakdown
4. Begin implementation with Phase 2.1 (Maven Dependencies)
5. Follow verification steps after each phase
6. Update progress in `progress.md` file
7. Report completion with migration summary

---

**Plan Status**: ✅ Ready for Implementation  
**Estimated Effort**: 3-5 days (based on 6 pages, 2 controllers, 1 service, 1 entity)  
**Next Command**: `/speckit.tasks` to generate detailed task list

---

*Document Version: 1.0*  
*Last Updated: December 3, 2025*
