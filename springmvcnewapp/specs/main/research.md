# Phase 0: Research & Technical Decisions

**Feature**: Struts to Spring MVC Migration  
**Date**: 2025-12-03  
**Status**: Complete

---

## Overview

This document consolidates all technical research and decision-making for the Struts-to-Spring MVC migration. All "NEEDS CLARIFICATION" items from the Technical Context have been resolved through analysis of the reference Struts project and Spring MVC best practices.

---

## Research Tasks & Findings

### 1. Data Access Layer Strategy

**Decision**: Use Spring JDBC Template (JdbcTemplate)

**Rationale**:
- Reference Struts project uses raw JDBC in UserService
- Simple CRUD operations don't require ORM complexity
- JdbcTemplate provides cleaner API than raw JDBC while maintaining control
- H2 in-memory database is simple schema (single `users` table)
- Aligns with "code-level migration only" principle (minimal refactoring)

**Alternatives Considered**:
- **Spring Data JPA**: Rejected due to added complexity for simple use case, ORM overhead not needed
- **Raw JDBC**: Rejected as JdbcTemplate is cleaner and standard Spring approach
- **MyBatis**: Rejected as overkill for 5 CRUD operations

**Implementation Notes**:
- Use `JdbcTemplate` with `RowMapper` for User entity
- Database initialization via `schema.sql` and `data.sql` in resources
- No repository interface needed; service layer calls JdbcTemplate directly

---

### 2. View Resolution & JSP Configuration

**Decision**: InternalResourceViewResolver with JSP prefix/suffix

**Rationale**:
- Standard Spring MVC approach for JSP views
- Prefix: `/WEB-INF/jsp/`, Suffix: `.jsp`
- Controllers return logical view names (e.g., "home" → "/WEB-INF/jsp/home.jsp")
- Prevents direct JSP access (security)

**Alternatives Considered**:
- **Thymeleaf**: Rejected to maintain feature parity with JSP-based Struts app
- **No view resolver**: Rejected as controllers would need full paths

**Implementation Notes**:
```java
@Bean
public ViewResolver viewResolver() {
    InternalResourceViewResolver resolver = new InternalResourceViewResolver();
    resolver.setPrefix("/WEB-INF/jsp/");
    resolver.setSuffix(".jsp");
    return resolver;
}
```

---

### 3. Layout/Template Strategy (Replacing Tiles)

**Decision**: JSP includes with `<jsp:include>` for common sections

**Rationale**:
- Constitution Principle 7 mandates Tiles removal
- JSP includes are simplest replacement for header/menu/footer
- No additional dependencies required
- Reference Struts project uses Tiles, but migration spec allows simpler approach

**Alternatives Considered**:
- **Sitemesh**: Rejected as additional dependency violates simplicity
- **Apache Tiles for Spring**: Rejected per constitutional mandate

**Implementation Notes**:
- Create `/WEB-INF/jsp/common/header.jsp`, `menu.jsp`, `footer.jsp`
- Each page includes: `<jsp:include page="/WEB-INF/jsp/common/header.jsp" />`
- Pass page title as parameter: `<jsp:param name="pageTitle" value="User List"/>`

---

### 4. Form Validation Strategy

**Decision**: Jakarta Bean Validation with Spring's validator integration

**Rationale**:
- Spec requires Jakarta validation annotations
- Spring MVC automatically validates `@Valid` parameters
- Field-level errors integrate with `<form:errors>` tag
- Unique email constraint validated at service layer (business rule)

**Alternatives Considered**:
- **Spring Validator interface**: Rejected as Jakarta annotations are standard
- **Client-side only**: Rejected as server-side validation is required

**Implementation Notes**:
```java
// User.java
@NotBlank(message = "First name is required")
private String firstName;

@NotBlank(message = "Email is required")
@Email(message = "Invalid email format")
private String email;

// UserController.java
@PostMapping("/save")
public String saveUser(@Valid User user, BindingResult result, ...) {
    if (result.hasErrors()) {
        return "user-form";
    }
    // Check email uniqueness in service
}
```

---

### 5. Configuration Approach

**Decision**: Java-based configuration with `@Configuration` classes

**Rationale**:
- Modern Spring best practice (vs XML)
- Type-safe, refactor-friendly
- Easier testing and debugging
- Reference project uses struts.xml, but Spring favors Java config

**Alternatives Considered**:
- **XML-based configuration**: Rejected as legacy approach
- **Spring Boot**: Rejected to keep migration focused on Spring MVC core

**Implementation Notes**:
- `WebMvcConfig.java`: Extends `WebMvcConfigurer`, configures view resolver, static resources
- `DataSourceConfig.java`: Configures H2 DataSource and JdbcTemplate beans
- `web.xml`: Minimal servlet mapping for DispatcherServlet

---

### 6. Database Initialization Approach

**Decision**: Spring JDBC's init scripts (`schema.sql` and `data.sql`)

**Rationale**:
- Automatic execution on DataSource initialization
- Place scripts in `src/main/resources/`
- H2 in-memory mode creates fresh DB on each restart
- Spec requires 3 sample users on startup

**Alternatives Considered**:
- **Manual initialization in @PostConstruct**: Rejected as less maintainable
- **Flyway/Liquibase**: Rejected as overkill for single table

**Implementation Notes**:
```sql
-- schema.sql
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

-- data.sql
INSERT INTO users (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0102'),
('Mike', 'Johnson', 'mike.johnson@example.com', '555-0103');
```

---

### 7. Flash Attributes for Success/Error Messages

**Decision**: Spring's RedirectAttributes for flash scope

**Rationale**:
- Prevents duplicate submissions on refresh (Post-Redirect-Get pattern)
- Messages survive redirect and auto-clear after display
- Replacement for Struts ActionMessage

**Implementation Notes**:
```java
@PostMapping("/save")
public String saveUser(..., RedirectAttributes redirectAttributes) {
    userService.save(user);
    redirectAttributes.addFlashAttribute("successMessage", "User saved successfully");
    return "redirect:/user-list";
}
```

JSP displays:
```jsp
<c:if test="${not empty successMessage}">
    <div class="alert success">${successMessage}</div>
</c:if>
```

---

### 8. Testing Strategy

**Decision**: JUnit 5 + Mockito + Spring Test (MockMvc)

**Rationale**:
- Spec mandates JUnit 5 and Mockito
- MockMvc for integration testing controllers without server
- Mockito for isolating service tests
- Target 80% code coverage

**Test Structure**:
- **Unit Tests**: UserServiceTest (mock JdbcTemplate)
- **Integration Tests**: UserControllerTest (MockMvc with @WebMvcTest)
- **Assertions**: AssertJ for fluent assertions

---

### 9. Action-to-Controller Mapping

**Decision**: Direct conversion with @GetMapping/@PostMapping

**Mapping Table**:

| Struts Action | Struts Method | Spring Controller | Spring Method | HTTP Method | URL |
|--------------|---------------|-------------------|---------------|-------------|-----|
| IndexAction | execute() | HomeController | home() | GET | / or /home |
| UserAction | list() | UserController | listUsers() | GET | /user-list |
| UserAction | showForm() | UserController | showForm() | GET | /user-form |
| UserAction | edit() | UserController | editUser() | GET | /user-form?id={id} |
| UserAction | save() | UserController | saveUser() | POST | /user/save |
| UserAction | delete() | UserAction | deleteUser() | GET | /user/delete?id={id} |

**Implementation Notes**:
- `@RequestMapping` at class level: `@RequestMapping("/user")`
- Specific methods use `@GetMapping` or `@PostMapping`
- `Model` parameter replaces Struts ValueStack
- `@RequestParam` for query parameters (id)
- `@ModelAttribute` for form binding

---

### 10. Maven Dependency Management

**Decision**: Remove all Struts dependencies, add Spring MVC stack

**Dependencies to Remove**:
- struts2-core
- struts2-convention-plugin
- struts2-config-browser-plugin
- struts2-tiles-plugin

**Dependencies to Add**:
- spring-webmvc (6.1.x - latest Jakarta-compatible)
- spring-context
- spring-jdbc
- jakarta.servlet-api (6.0.0)
- jsp-api, jstl (Jakarta versions)
- h2 database
- jakarta.validation-api
- hibernate-validator (Jakarta implementation)
- junit-jupiter (5.10.x)
- mockito-core
- spring-test

---

## Summary of Decisions

All technical unknowns have been resolved. The migration will:
1. Use **JdbcTemplate** for data access
2. Use **Java-based @Configuration** for Spring setup
3. Replace Tiles with **JSP includes**
4. Use **Jakarta Bean Validation** + service-layer checks
5. Follow **Post-Redirect-Get** pattern with flash attributes
6. Test with **JUnit 5, Mockito, MockMvc**
7. Initialize DB with **schema.sql/data.sql**

These decisions align with constitutional principles (code-level only, complete Struts elimination, Jakarta namespace, incremental verification).

---

**Phase 0 Status**: ✅ **COMPLETE** - All research tasks resolved, no blockers for Phase 1.
