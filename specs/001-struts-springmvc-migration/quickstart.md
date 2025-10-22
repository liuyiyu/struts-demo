# Quick Start Guide: Struts to Spring MVC Migration

**Date**: October 21, 2025  
**Feature**: Struts to Spring MVC Migration

## Overview

This guide provides the essential steps to migrate the Struts 2 application to Spring MVC, focusing on successful compilation and functionality preservation.

## Prerequisites

- Java 8+ installed
- Maven 3.6+ installed  
- IDE with Spring support (optional but recommended)
- Existing Struts demo application as starting point

## Migration Steps

### Step 1: Update Maven Dependencies

**File**: `pom.xml`

**Remove** Struts dependencies:
```xml
<!-- Remove these -->
<dependency>
    <groupId>org.apache.struts</groupId>
    <artifactId>struts2-core</artifactId>
</dependency>
<dependency>
    <groupId>org.apache.struts</groupId>
    <artifactId>struts2-convention-plugin</artifactId>
</dependency>
```

**Add** Spring MVC dependencies:
```xml
<!-- Add these -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>5.3.30</version>
</dependency>
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-context</artifactId>
    <version>5.3.30</version>
</dependency>
```

### Step 2: Create Spring MVC Configuration

**File**: `src/main/java/com/example/config/WebMvcConfig.java`

```java
@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.example")
public class WebMvcConfig implements WebMvcConfigurer {
    
    @Bean
    public ViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/");
        resolver.setSuffix(".jsp");
        return resolver;
    }
}
```

### Step 3: Update web.xml

**File**: `src/main/webapp/WEB-INF/web.xml`

Replace Struts filter with Spring DispatcherServlet:
```xml
<servlet>
    <servlet-name>dispatcher</servlet-name>
    <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
    <init-param>
        <param-name>contextClass</param-name>
        <param-value>org.springframework.web.context.support.AnnotationConfigWebApplicationContext</param-value>
    </init-param>
    <init-param>
        <param-name>contextConfigLocation</param-name>
        <param-value>com.example.config.WebMvcConfig</param-value>
    </init-param>
    <load-on-startup>1</load-on-startup>
</servlet>

<servlet-mapping>
    <servlet-name>dispatcher</servlet-name>
    <url-pattern>/</url-pattern>
</servlet-mapping>
```

### Step 4: Convert Actions to Controllers

**Create**: `src/main/java/com/example/controller/UserController.java`

```java
@Controller
public class UserController {
    
    private final UserService userService;
    
    public UserController(UserService userService) {
        this.userService = userService;
    }
    
    @RequestMapping(value = "/users", method = RequestMethod.GET)
    public String listUsers(Model model) {
        model.addAttribute("users", userService.getAllUsers());
        return "user-list";
    }
    
    // Additional methods...
}
```

### Step 5: Update Service with Spring Annotations

**File**: `src/main/java/com/example/service/UserService.java`

Add `@Service` annotation:
```java
@Service
public class UserService {
    // Existing implementation unchanged
}
```

### Step 6: Convert JSP Tags

**Files**: All `*.jsp` files in `src/main/webapp/`

**Add tag library declarations**:
```jsp
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
```

**Convert form tags**:
```jsp
<!-- From Struts -->
<s:form action="saveUser">
    <s:textfield name="firstName" label="First Name"/>
</s:form>

<!-- To Spring -->
<form:form modelAttribute="user" action="/users" method="post">
    <form:input path="firstName" placeholder="First Name"/>
</form:form>
```

## Compilation Verification

After each step, verify compilation:
```bash
mvn clean compile
```

Expected result: `BUILD SUCCESS` with no compilation errors.

## Testing the Migration

1. **Build the application**:
   ```bash
   mvn clean package
   ```

2. **Run with Jetty**:
   ```bash
   mvn jetty:run
   ```

3. **Access the application**:
   - Open browser to `http://localhost:8080/struts-demo/`
   - Verify home page displays
   - Test user list: `http://localhost:8080/struts-demo/users`
   - Test user creation and editing

## Common Issues & Solutions

### Compilation Errors

**Issue**: Missing Spring dependencies  
**Solution**: Verify all Struts dependencies removed and Spring dependencies added

**Issue**: Missing @Controller annotation  
**Solution**: Add `@Controller` to all controller classes

### Runtime Issues

**Issue**: 404 errors on all pages  
**Solution**: Check DispatcherServlet mapping in web.xml

**Issue**: JSP compilation errors  
**Solution**: Verify Spring tag library declarations in JSP files

**Issue**: Service injection failures  
**Solution**: Add `@Service` annotation and verify component scanning configuration

## Success Criteria Verification

✅ **Compilation**: `mvn clean compile` succeeds  
✅ **Packaging**: `mvn clean package` succeeds  
✅ **Runtime**: Application starts without errors  
✅ **Functionality**: All CRUD operations work identically to Struts version  
✅ **No Struts References**: All `org.apache.struts` imports removed

## Next Steps

After successful migration:
- Consider adding Spring Boot for simplified configuration
- Implement Spring Data JPA for data layer
- Add comprehensive test coverage with Spring Test framework
- Consider migrating to Thymeleaf for modern templating