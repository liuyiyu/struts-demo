# Implementation Plan: Spring MVC Home Page Migration

**Feature**: Migrate Struts Index/Home Page to Spring MVC  
**Plan Version**: 1.0  
**Created**: December 3, 2025  
**Focus**: Struts Foundation and Index/Home Page functionality only

---

## Executive Summary

This plan details the technical implementation for migrating the Index/Home page from Apache Struts 2 to Spring MVC. The migration focuses on establishing the foundational Spring MVC infrastructure and converting the home page functionality while preserving the existing UI/UX using Apache Tiles for template composition.

**Scope**: Index/Home page with header, footer, menu components and Tiles-based layout structure  
**Technology Stack**: Spring MVC 5.x, Apache Tiles 3.0, JSP, Java 21, Maven  
**Migration Approach**: Clean reimplementation in new workspace (springmvcnewapp)

---

## Constitution Check

### Architecture Principles
✅ **MVC Pattern**: Spring MVC controller-based architecture with clear separation of concerns  
✅ **Package Structure**: Using `com.example.newapp.*` namespace for new implementation  
✅ **View Technology**: JSP with Spring Form tags and JSTL (Tiles for layout composition)  
✅ **Dependency Injection**: Spring's @Autowired for service integration  
✅ **Configuration**: Java-based configuration preferred over XML where possible

### Code Conventions
✅ **Naming Conventions**:
- Controllers: `{Feature}Controller` (e.g., `HomeController`)
- Views: lowercase with hyphens (e.g., `home.jsp`)
- URL Mappings: RESTful style (e.g., `/`, `/index`)

✅ **Testing Requirements**:
- Unit tests for all controllers (minimum 80% coverage)
- Integration tests for complete request flows
- JUnit 5 and Mockito for testing

### Quality Gates
✅ **Compilation**: Code must compile successfully after each phase  
✅ **No Struts Dependencies**: All Struts 2 imports and references removed  
✅ **Code Coverage**: Minimum 80% test coverage required  
✅ **Accessibility**: WCAG 2.1 Level AA compliance for views

---

## Technical Context

### Source Application (struts-demo)
- **Framework**: Apache Struts 2.5.30
- **Template Engine**: Apache Tiles 3.0
- **Java Version**: Java 8
- **Build Tool**: Maven
- **Package**: `com.example.*`
- **Key Components**:
  - `IndexAction.java` - Home page controller
  - `struts.xml` - Action mappings and Tiles integration
  - `tiles.xml` - Layout definitions
  - `web.xml` - Servlet configuration
  - JSP templates with Struts tags

### Target Application (springmvcnewapp)
- **Framework**: Spring MVC 5.x with Jakarta namespace
- **Template Engine**: Apache Tiles 3.0 (preserved for compatibility)
- **Java Version**: Java 21
- **Build Tool**: Maven
- **Package**: `com.example.newapp.*`
- **View Technology**: JSP with Spring Form tags and JSTL
- **Testing**: JUnit 5, Mockito

### Technology Migration Map

| Component | From (Struts) | To (Spring MVC) |
|-----------|--------------|-----------------|
| Controller | `Action` extends `ActionSupport` | `@Controller` with `@RequestMapping` |
| Method | `execute()` returns String | `@GetMapping` methods returning String |
| Configuration | `struts.xml` | Java Config: `@Configuration`, `@EnableWebMvc` |
| Web Config | `StrutsPrepareAndExecuteFilter` | `DispatcherServlet` |
| View Resolution | Struts + Tiles result type | `TilesViewResolver` |
| Tags | `<s:a>`, `<s:url>` | `<c:url>`, `<spring:url>` |
| Tiles Integration | `struts2-tiles-plugin` | `spring-webmvc` + `tiles-jsp` |
| Listener | `StrutsTilesListener` | `TilesConfigurer` bean |

### Dependencies Required

**Add to pom.xml:**
```xml
<!-- Spring MVC Core -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>5.3.30</version>
</dependency>

<!-- Spring Context -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-context</artifactId>
    <version>5.3.30</version>
</dependency>

<!-- Apache Tiles - Spring Integration -->
<dependency>
    <groupId>org.apache.tiles</groupId>
    <artifactId>tiles-jsp</artifactId>
    <version>3.0.8</version>
</dependency>

<dependency>
    <groupId>org.apache.tiles</groupId>
    <artifactId>tiles-servlet</artifactId>
    <version>3.0.8</version>
</dependency>

<dependency>
    <groupId>org.apache.tiles</groupId>
    <artifactId>tiles-core</artifactId>
    <version>3.0.8</version>
</dependency>

<!-- JSTL -->
<dependency>
    <groupId>javax.servlet</groupId>
    <artifactId>jstl</artifactId>
    <version>1.2</version>
</dependency>

<!-- Servlet API (provided) -->
<dependency>
    <groupId>javax.servlet</groupId>
    <artifactId>javax.servlet-api</artifactId>
    <version>4.0.1</version>
    <scope>provided</scope>
</dependency>

<!-- JSP API (provided) -->
<dependency>
    <groupId>javax.servlet.jsp</groupId>
    <artifactId>javax.servlet.jsp-api</artifactId>
    <version>2.3.3</version>
    <scope>provided</scope>
</dependency>

<!-- Testing -->
<dependency>
    <groupId>org.junit.jupiter</groupId>
    <artifactId>junit-jupiter</artifactId>
    <version>5.9.3</version>
    <scope>test</scope>
</dependency>

<dependency>
    <groupId>org.mockito</groupId>
    <artifactId>mockito-core</artifactId>
    <version>5.3.1</version>
    <scope>test</scope>
</dependency>

<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-test</artifactId>
    <version>5.3.30</version>
    <scope>test</scope>
</dependency>
```

**Remove from pom.xml:**
- `struts2-core`
- `struts2-tiles-plugin`
- `struts2-convention-plugin`
- `struts2-config-browser-plugin`

### Integration Points

1. **DispatcherServlet**: Front controller for all requests (replaces StrutsPrepareAndExecuteFilter)
2. **TilesViewResolver**: Resolves view names to Tiles definitions
3. **InternalResourceViewResolver**: Fallback for direct JSP resolution
4. **TilesConfigurer**: Loads tiles.xml configuration
5. **ComponentScan**: Discovers @Controller annotated classes

### Known Constraints

1. **Tiles Compatibility**: Must use Tiles 3.0.8 (compatible with Spring MVC and Servlet 4.0)
2. **Java Version**: Target is Java 21 (upgrade from Java 8 in source)
3. **Package Namespace**: New package `com.example.newapp.*` (different from legacy)
4. **View Location**: JSPs under `/WEB-INF/jsp/` in new structure
5. **URL Patterns**: Preserve existing URLs where possible (`/`, `/index`)
6. **No Breaking Changes**: Maintain URL compatibility for bookmarked links

---

## Phase 0: Foundation & Research

### Research Tasks

#### RT-01: Spring MVC + Tiles Integration
**Question**: What is the recommended approach for integrating Apache Tiles 3.0 with Spring MVC 5.x?

**Research Areas**:
- TilesConfigurer bean configuration
- TilesViewResolver setup and order
- Tiles definitions file location and naming
- Compatibility between Spring MVC 5.x and Tiles 3.0.8

**Findings**:
- Use `TilesConfigurer` bean to specify tiles definition files
- Configure `TilesViewResolver` with higher order than other view resolvers
- Place tiles.xml in `/WEB-INF/tiles/` or `/WEB-INF/`
- Tiles 3.0.8 compatible with Spring MVC 5.x and Servlet 4.0+

**Decision**: Use Java-based configuration with TilesConfigurer bean and TilesViewResolver

**Alternatives Considered**:
- XML-based Spring configuration (rejected: prefer Java config)
- JSP includes without Tiles (rejected: would require major JSP refactoring)
- Thymeleaf (rejected: out of scope, want to preserve existing JSP/Tiles structure)

#### RT-02: Struts Tags to Spring Tags Migration
**Question**: How to convert Struts tags (`<s:a>`, `<s:url>`) to Spring/JSTL equivalents?

**Research Areas**:
- Struts `<s:url>` → Spring `<c:url>` or `<spring:url>`
- Struts `<s:a>` → HTML `<a>` with JSTL URL generation
- Struts form tags → Spring form tags (not needed for home page)

**Findings**:
| Struts Tag | Spring/JSTL Equivalent | Example |
|------------|----------------------|---------|
| `<s:url action="..."/>` | `<c:url value="/..."/>` | `<c:url value="/users"/>` |
| `<s:a action="...">` | `<a href="<c:url value='/...'/>">` | `<a href="<c:url value='/users'/>">` |
| `<s:property value="..."/>` | `${...}` EL expression | `${message}` |

**Decision**: Use JSTL `<c:url>` for URL generation and standard HTML with EL expressions

#### RT-03: Web.xml vs Java Config
**Question**: Should web.xml be used or pure Java-based configuration with ServletInitializer?

**Research Areas**:
- web.xml with DispatcherServlet configuration
- `WebApplicationInitializer` for Java-based configuration
- Hybrid approach (web.xml + Java config beans)

**Findings**:
- Servlet 4.0 supports both approaches
- Java config provides type safety and IDE support
- Hybrid approach offers flexibility for deployment descriptors

**Decision**: Use hybrid approach - web.xml for servlet mapping, Java config for Spring beans

**Rationale**: Provides deployment descriptor for traditional servlet containers while using Java config for Spring components

#### RT-04: Project Structure and Package Organization
**Question**: How should the new Spring MVC project be organized?

**Research Areas**:
- Recommended Spring MVC project structure
- Package naming conventions for controllers, config, views
- Resource file locations (configuration, properties)

**Findings**:
```
springmvcnewapp/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/newapp/
│   │   │       ├── config/          # Spring configuration classes
│   │   │       ├── controller/      # MVC controllers
│   │   │       ├── service/         # Business services
│   │   │       └── model/           # Domain models
│   │   ├── resources/
│   │   │   └── application.properties
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           ├── jsp/             # JSP views
│   │           │   ├── layout/      # Tiles layout templates
│   │           │   └── pages/       # Page-specific content
│   │           ├── tiles/           # Tiles XML definitions
│   │           │   └── tiles.xml
│   │           └── web.xml
│   └── test/
│       └── java/
│           └── com/example/newapp/
│               ├── controller/       # Controller tests
│               └── integration/      # Integration tests
└── pom.xml
```

**Decision**: Follow Spring MVC best practices with clear separation of concerns

### Architecture Decisions

#### AD-01: Controller Layer Design
**Decision**: Use single `HomeController` class with `@GetMapping` for "/" and "/index"

**Rationale**:
- Simple, stateless controller (no business logic)
- Follows Spring MVC conventions
- Easy to test and maintain

**Implementation**:
```java
@Controller
public class HomeController {
    
    @GetMapping({"/", "/index"})
    public String home() {
        return "home";  // Resolves to Tiles definition "home"
    }
}
```

#### AD-02: View Resolution Strategy
**Decision**: Use TilesViewResolver with fallback to InternalResourceViewResolver

**Rationale**:
- Preserves existing Tiles layout structure
- Allows non-Tiles JSP views if needed
- TilesViewResolver checks first, falls back if definition not found

**Configuration**:
```java
@Bean
public TilesViewResolver tilesViewResolver() {
    TilesViewResolver resolver = new TilesViewResolver();
    resolver.setOrder(1);  // Higher priority
    return resolver;
}

@Bean
public InternalResourceViewResolver jspViewResolver() {
    InternalResourceViewResolver resolver = new InternalResourceViewResolver();
    resolver.setPrefix("/WEB-INF/jsp/");
    resolver.setSuffix(".jsp");
    resolver.setOrder(2);  // Lower priority
    return resolver;
}
```

#### AD-03: Tiles Configuration Preservation
**Decision**: Reuse existing tiles.xml with minimal modifications

**Rationale**:
- Tiles definitions are framework-agnostic
- Layout structure (header, menu, body, footer) remains unchanged
- Only JSP file paths need updating to new location

**Migration**:
- Copy tiles.xml from struts-demo to springmvcnewapp
- Update JSP file paths: `/WEB-INF/tiles/layout/` → `/WEB-INF/jsp/layout/`
- No changes to definition structure or attribute names

#### AD-04: Static Resource Handling
**Decision**: Use Spring MVC ResourceHandler for CSS/JS/images (if any)

**Configuration**:
```java
@Override
public void addResourceHandlers(ResourceHandlerRegistry registry) {
    registry.addResourceHandler("/static/**")
            .addResourceLocations("/static/");
}
```

**Note**: Current implementation uses inline CSS; this prepares for future CSS extraction

---

## Phase 1: Infrastructure Setup

### Task 1.1: Create Project Structure
**Duration**: 30 minutes  
**Priority**: High (prerequisite for all other tasks)

**Actions**:
1. Create directory structure in springmvcnewapp workspace:
   ```
   src/main/java/com/example/newapp/config/
   src/main/java/com/example/newapp/controller/
   src/main/webapp/WEB-INF/jsp/layout/
   src/main/webapp/WEB-INF/jsp/pages/
   src/main/webapp/WEB-INF/tiles/
   src/test/java/com/example/newapp/controller/
   ```

2. Create placeholder files:
   - `src/main/resources/application.properties` (empty for now)
   - `src/main/webapp/WEB-INF/web.xml` (servlet configuration)

**Verification**:
- Directory structure matches planned layout
- All directories are accessible

**Dependencies**: None

---

### Task 1.2: Configure Maven Dependencies
**Duration**: 20 minutes  
**Priority**: High

**File**: `springmvcnewapp/pom.xml`

**Actions**:
1. Set project properties:
   ```xml
   <properties>
       <maven.compiler.source>21</maven.compiler.source>
       <maven.compiler.target>21</maven.compiler.target>
       <spring.version>5.3.30</spring.version>
       <tiles.version>3.0.8</tiles.version>
   </properties>
   ```

2. Add Spring MVC dependencies (as listed in Technical Context)

3. Add Apache Tiles dependencies

4. Add Servlet/JSP APIs (provided scope)

5. Add testing dependencies (JUnit 5, Mockito, Spring Test)

6. Remove any Struts dependencies (if present)

7. Configure Maven compiler plugin for Java 21

8. Configure Maven war plugin

**Verification**:
```powershell
cd springmvcnewapp
mvn clean compile
```
Should complete successfully without errors

**Dependencies**: Task 1.1 (project structure)

---

### Task 1.3: Configure DispatcherServlet in web.xml
**Duration**: 20 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/web.xml`

**Actions**:
1. Create web.xml with Servlet 4.0 schema

2. Configure DispatcherServlet:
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
           <param-value>com.example.newapp.config</param-value>
       </init-param>
       <load-on-startup>1</load-on-startup>
   </servlet>
   
   <servlet-mapping>
       <servlet-name>dispatcher</servlet-name>
       <url-pattern>/</url-pattern>
   </servlet-mapping>
   ```

3. Set welcome file to index (will be handled by controller):
   ```xml
   <welcome-file-list>
       <welcome-file>index</welcome-file>
   </welcome-file-list>
   ```

4. Configure session timeout (30 minutes)

**Verification**:
- web.xml is well-formed XML
- DispatcherServlet configured correctly
- URL pattern is "/" (handles all requests)

**Dependencies**: Task 1.2 (Maven dependencies)

---

### Task 1.4: Create Spring MVC Configuration
**Duration**: 30 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/java/com/example/newapp/config/WebMvcConfig.java`

**Actions**:
1. Create `@Configuration` class with `@EnableWebMvc`

2. Implement `WebMvcConfigurer` interface

3. Configure component scanning:
   ```java
   @ComponentScan(basePackages = "com.example.newapp")
   ```

4. Configure TilesConfigurer bean:
   ```java
   @Bean
   public TilesConfigurer tilesConfigurer() {
       TilesConfigurer configurer = new TilesConfigurer();
       configurer.setDefinitions("/WEB-INF/tiles/tiles.xml");
       configurer.setCheckRefresh(true);  // For development
       return configurer;
   }
   ```

5. Configure TilesViewResolver:
   ```java
   @Bean
   public TilesViewResolver tilesViewResolver() {
       TilesViewResolver resolver = new TilesViewResolver();
       resolver.setOrder(1);
       return resolver;
   }
   ```

6. Configure JSP ViewResolver (fallback):
   ```java
   @Bean
   public InternalResourceViewResolver jspViewResolver() {
       InternalResourceViewResolver resolver = new InternalResourceViewResolver();
       resolver.setPrefix("/WEB-INF/jsp/");
       resolver.setSuffix(".jsp");
       resolver.setOrder(2);
       return resolver;
   }
   ```

7. Configure static resource handling:
   ```java
   @Override
   public void addResourceHandlers(ResourceHandlerRegistry registry) {
       registry.addResourceHandler("/static/**")
               .addResourceLocations("/static/");
   }
   ```

**Verification**:
```powershell
mvn clean compile
```
Should compile without errors

**Dependencies**: Task 1.3 (web.xml configuration)

---

## Phase 2: Controller Implementation

### Task 2.1: Implement HomeController
**Duration**: 20 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/java/com/example/newapp/controller/HomeController.java`

**Actions**:
1. Create HomeController class with `@Controller` annotation

2. Add package declaration: `package com.example.newapp.controller;`

3. Implement GET mapping for home page:
   ```java
   package com.example.newapp.controller;
   
   import org.springframework.stereotype.Controller;
   import org.springframework.web.bind.annotation.GetMapping;
   
   /**
    * Controller for home page functionality.
    * Handles requests for the application root and index pages.
    */
   @Controller
   public class HomeController {
       
       /**
        * Display the home page.
        * 
        * @return view name "home" which resolves to Tiles definition
        */
       @GetMapping({"/", "/index"})
       public String home() {
           return "home";
       }
   }
   ```

4. Add JavaDoc comments for class and method

**Verification**:
```powershell
mvn clean compile
```
Controller should compile successfully

**Dependencies**: Task 1.4 (Spring MVC configuration)

---

### Task 2.2: Create HomeController Unit Tests
**Duration**: 30 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/test/java/com/example/newapp/controller/HomeControllerTest.java`

**Actions**:
1. Create test class with JUnit 5 annotations

2. Test home() method returns correct view name:
   ```java
   package com.example.newapp.controller;
   
   import org.junit.jupiter.api.BeforeEach;
   import org.junit.jupiter.api.Test;
   import static org.junit.jupiter.api.Assertions.*;
   
   class HomeControllerTest {
       
       private HomeController controller;
       
       @BeforeEach
       void setUp() {
           controller = new HomeController();
       }
       
       @Test
       void home_ShouldReturnHomeViewName() {
           String viewName = controller.home();
           assertEquals("home", viewName);
       }
   }
   ```

3. Add integration test with MockMvc:
   ```java
   package com.example.newapp.controller;
   
   import com.example.newapp.config.WebMvcConfig;
   import org.junit.jupiter.api.Test;
   import org.springframework.beans.factory.annotation.Autowired;
   import org.springframework.test.context.junit.jupiter.web.SpringJUnitWebConfig;
   import org.springframework.test.web.servlet.MockMvc;
   import org.springframework.test.web.servlet.setup.MockMvcBuilders;
   import org.springframework.web.context.WebApplicationContext;
   
   import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
   import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
   
   @SpringJUnitWebConfig(classes = WebMvcConfig.class)
   class HomeControllerIntegrationTest {
       
       @Autowired
       private WebApplicationContext context;
       
       private MockMvc mockMvc;
       
       @BeforeEach
       void setUp() {
           mockMvc = MockMvcBuilders.webAppContextSetup(context).build();
       }
       
       @Test
       void testHomePageAccessAtRoot() throws Exception {
           mockMvc.perform(get("/"))
                   .andExpect(status().isOk())
                   .andExpect(view().name("home"));
       }
       
       @Test
       void testHomePageAccessAtIndex() throws Exception {
           mockMvc.perform(get("/index"))
                   .andExpect(status().isOk())
                   .andExpect(view().name("home"));
       }
   }
   ```

**Verification**:
```powershell
mvn test
```
All tests should pass, coverage should be ≥ 80%

**Dependencies**: Task 2.1 (HomeController implementation)

---

## Phase 3: View Layer Migration

### Task 3.1: Configure Tiles Definitions
**Duration**: 20 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/tiles/tiles.xml`

**Actions**:
1. Copy tiles.xml from struts-demo to new location

2. Update JSP file paths to new structure:
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE tiles-definitions PUBLIC
           "-//Apache Software Foundation//DTD Tiles Configuration 3.0//EN"
           "http://tiles.apache.org/dtds/tiles-config_3_0.dtd">
   
   <tiles-definitions>
       <!-- Base Layout Definition -->
       <definition name="baseLayout" template="/WEB-INF/jsp/layout/base-layout.jsp">
           <put-attribute name="title" value="Spring MVC Demo"/>
           <put-attribute name="header" value="/WEB-INF/jsp/layout/header.jsp"/>
           <put-attribute name="menu" value="/WEB-INF/jsp/layout/menu.jsp"/>
           <put-attribute name="body" value=""/>
           <put-attribute name="footer" value="/WEB-INF/jsp/layout/footer.jsp"/>
       </definition>
   
       <!-- Home Page -->
       <definition name="home" extends="baseLayout">
           <put-attribute name="title" value="Home - Spring MVC Demo"/>
           <put-attribute name="body" value="/WEB-INF/jsp/pages/home.jsp"/>
       </definition>
   </tiles-definitions>
   ```

3. Verify definition structure matches legacy (only paths changed)

**Verification**:
- tiles.xml is well-formed XML
- All JSP paths point to new location
- Definition names match controller return values

**Dependencies**: Task 1.4 (Spring MVC configuration with TilesConfigurer)

---

### Task 3.2: Migrate Base Layout Template
**Duration**: 25 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/base-layout.jsp`

**Actions**:
1. Copy base-layout.jsp from struts-demo `/WEB-INF/tiles/layout/`

2. Update taglib directives (Tiles tags remain the same):
   ```jsp
   <%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>
   <%@ page contentType="text/html;charset=UTF-8" language="java" %>
   ```

3. Keep existing Tiles insertion tags (no changes needed):
   ```jsp
   <tiles:insertAttribute name="header"/>
   <tiles:insertAttribute name="menu"/>
   <tiles:insertAttribute name="body"/>
   <tiles:insertAttribute name="footer"/>
   ```

4. Preserve existing HTML structure and inline CSS

5. No Struts tags to convert (base-layout only uses Tiles tags)

**Verification**:
- JSP is syntactically valid
- Tiles tags are correct
- No Struts tag references remain

**Dependencies**: Task 3.1 (Tiles definitions)

---

### Task 3.3: Migrate Header Component
**Duration**: 20 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/header.jsp`

**Actions**:
1. Copy header.jsp from struts-demo `/WEB-INF/tiles/layout/`

2. Add JSP page directive:
   ```jsp
   <%@ page contentType="text/html;charset=UTF-8" language="java" %>
   ```

3. Update application title text:
   - Change: "Struts Demo Application"
   - To: "Spring MVC Demo Application"

4. Update framework identification:
   - Change: "Apache Struts 2 with Tiles"
   - To: "Spring MVC with Tiles"

5. Preserve all inline styling (no changes)

6. No Struts tags present (pure HTML component)

**Verification**:
- JSP is syntactically valid
- Text content updated to Spring MVC
- Styling preserved

**Dependencies**: Task 3.1 (Tiles definitions)

---

### Task 3.4: Migrate Footer Component
**Duration**: 15 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/footer.jsp`

**Actions**:
1. Copy footer.jsp from struts-demo `/WEB-INF/tiles/layout/`

2. Add JSP page directive

3. Update copyright and text:
   - Change: "Struts Demo Application"
   - To: "Spring MVC Demo Application"
   - Change: "Built with Apache Struts 2 and Apache Tiles"
   - To: "Built with Spring MVC and Apache Tiles"

4. Update links:
   - Remove or update Struts documentation link
   - Add Spring Framework documentation link
   - Keep Apache Tiles link

5. Preserve inline styling

**Verification**:
- JSP is syntactically valid
- Links are valid and open in new tab
- Text content updated

**Dependencies**: Task 3.1 (Tiles definitions)

---

### Task 3.5: Migrate Menu Component
**Duration**: 30 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/menu.jsp`

**Actions**:
1. Copy menu.jsp from struts-demo `/WEB-INF/tiles/layout/`

2. Add required taglib directives:
   ```jsp
   <%@ page contentType="text/html;charset=UTF-8" language="java" %>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
   ```

3. Convert Struts tags to JSTL:
   
   **Before (Struts)**:
   ```jsp
   <s:a action="index" style="...">
       <span style="margin-right: 10px;">🏠</span>Home
   </s:a>
   ```
   
   **After (JSTL)**:
   ```jsp
   <a href="<c:url value='/'/>" style="...">
       <span style="margin-right: 10px;">🏠</span>Home
   </a>
   ```

4. Update all navigation links:
   - Home: `<c:url value='/'/>` or `<c:url value='/index'/>`
   - User List: `<c:url value='/users'/>` (or `/user-list` for compatibility)
   - Add User: `<c:url value='/users/new'/>` (or `/user-form` for compatibility)

5. Preserve inline styles and hover effects

6. Update Quick Info section:
   - Framework: Spring MVC 5.x
   - Template: Apache Tiles
   - (keep Database: H2 if applicable)

**Verification**:
- JSP is syntactically valid
- All Struts tags converted to JSTL
- URLs generated correctly
- Inline styles preserved

**Dependencies**: Task 3.1 (Tiles definitions)

---

### Task 3.6: Migrate Home Page Content
**Duration**: 30 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/pages/home.jsp`

**Actions**:
1. Copy home.jsp from struts-demo `/WEB-INF/tiles/pages/`

2. Add required taglib directives:
   ```jsp
   <%@ page contentType="text/html;charset=UTF-8" language="java" %>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
   ```

3. Update welcome text:
   - Change: "Welcome to Struts Demo Application"
   - To: "Welcome to Spring MVC Demo Application"
   - Change: "Apache Struts 2 framework"
   - To: "Spring MVC framework"

4. Convert Struts tags to JSTL in Quick Start section:
   
   **Before**:
   ```jsp
   <s:a action="user-list" style="...">View Users →</s:a>
   <s:a action="user-form" style="...">Add New User →</s:a>
   ```
   
   **After**:
   ```jsp
   <a href="<c:url value='/users'/>" style="...">View Users →</a>
   <a href="<c:url value='/users/new'/>" style="...">Add New User →</a>
   ```

5. Update Features list:
   - Change "Struts 2 Framework" to "Spring MVC Framework"
   - Keep other features (User Management, Tiles Layout, H2 Database, JSP Templates)

6. Update About section:
   - Change framework references from Struts to Spring MVC
   - Keep explanation of Tiles integration

7. Preserve all inline styles and layout structure

**Verification**:
- JSP is syntactically valid
- All Struts tags converted to JSTL
- Text content updated to Spring MVC
- Links work correctly
- Layout and styling preserved

**Dependencies**: Task 3.1 (Tiles definitions)

---

## Phase 4: Testing & Validation

### Task 4.1: End-to-End Integration Test
**Duration**: 40 minutes  
**Priority**: High

**File**: `springmvcnewapp/src/test/java/com/example/newapp/integration/HomePageIntegrationTest.java`

**Actions**:
1. Create integration test class with Spring test annotations

2. Test complete request flow:
   ```java
   @SpringJUnitWebConfig(classes = {WebMvcConfig.class})
   @WebAppConfiguration
   class HomePageIntegrationTest {
       
       @Autowired
       private WebApplicationContext wac;
       
       private MockMvc mockMvc;
       
       @BeforeEach
       void setup() {
           this.mockMvc = MockMvcBuilders.webAppContextSetup(this.wac).build();
       }
       
       @Test
       void homePageShouldLoadSuccessfully() throws Exception {
           mockMvc.perform(get("/"))
                   .andExpect(status().isOk())
                   .andExpect(view().name("home"))
                   .andExpect(forwardedUrl(null));  // Tiles handles forwarding
       }
       
       @Test
       void indexUrlShouldRouteToHome() throws Exception {
           mockMvc.perform(get("/index"))
                   .andExpect(status().isOk())
                   .andExpect(view().name("home"));
       }
   }
   ```

3. Test view rendering (if possible with Tiles):
   - Verify Tiles definition resolution
   - Check for JSP compilation errors

**Verification**:
```powershell
mvn clean test
```
All integration tests pass

**Dependencies**: All Phase 3 tasks (complete view layer)

---

### Task 4.2: Manual Testing with Embedded Server
**Duration**: 30 minutes  
**Priority**: Medium

**Actions**:
1. Configure Jetty or Tomcat Maven plugin in pom.xml:
   ```xml
   <plugin>
       <groupId>org.eclipse.jetty</groupId>
       <artifactId>jetty-maven-plugin</artifactId>
       <version>11.0.15</version>
       <configuration>
           <httpConnector>
               <port>8080</port>
           </httpConnector>
           <webApp>
               <contextPath>/springmvcnewapp</contextPath>
           </webApp>
       </configuration>
   </plugin>
   ```

2. Build and start server:
   ```powershell
   mvn clean package
   mvn jetty:run
   ```

3. Manual test checklist:
   - [ ] Access http://localhost:8080/springmvcnewapp/
   - [ ] Verify page loads without errors
   - [ ] Check header displays "Spring MVC Demo Application"
   - [ ] Verify menu shows all three navigation items with icons
   - [ ] Check footer displays copyright and links
   - [ ] Verify main content shows welcome message
   - [ ] Check Features card displays all features
   - [ ] Verify Quick Start links are present
   - [ ] Check About panel displays information
   - [ ] Test navigation: click each menu item (may show 404 if not implemented)
   - [ ] Verify responsive design at different viewport sizes
   - [ ] Check browser console for errors (should be none)
   - [ ] Verify hover effects on menu items
   - [ ] Test browser back button functionality

4. Performance check:
   - [ ] Page load time < 2 seconds (first load)
   - [ ] Page load time < 1 second (cached)

5. Accessibility check:
   - [ ] Use browser DevTools accessibility audit
   - [ ] Verify color contrast meets WCAG AA
   - [ ] Check keyboard navigation works

**Verification**:
- All manual test items pass
- No console errors
- Page renders correctly
- Navigation links work (or show expected 404 for unimplemented features)

**Dependencies**: Task 4.1 (integration tests passing)

---

### Task 4.3: Code Coverage Verification
**Duration**: 20 minutes  
**Priority**: High

**Actions**:
1. Configure JaCoCo Maven plugin in pom.xml:
   ```xml
   <plugin>
       <groupId>org.jacoco</groupId>
       <artifactId>jacoco-maven-plugin</artifactId>
       <version>0.8.10</version>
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
                           <element>PACKAGE</element>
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

2. Run tests with coverage:
   ```powershell
   mvn clean test jacoco:report
   ```

3. Review coverage report:
   - Open: `target/site/jacoco/index.html`
   - Verify HomeController coverage ≥ 80%
   - Verify overall package coverage ≥ 80%

4. If coverage < 80%, add missing tests

**Verification**:
- JaCoCo report shows ≥ 80% line coverage
- No uncovered critical paths

**Dependencies**: Task 2.2 (unit tests), Task 4.1 (integration tests)

---

## Phase 5: Documentation & Cleanup

### Task 5.1: Create Migration Progress Document
**Duration**: 30 minutes  
**Priority**: Medium

**File**: `springmvcnewapp/docs/migration-progress.md`

**Actions**:
1. Create documentation of completed migration

2. Include checklist of migrated components:
   ```markdown
   # Home Page Migration Progress
   
   ## Completed Components
   - [✓] Maven dependencies updated
   - [✓] Spring MVC configuration created
   - [✓] DispatcherServlet configured
   - [✓] Tiles integration configured
   - [✓] HomeController implemented
   - [✓] Base layout template migrated
   - [✓] Header component migrated
   - [✓] Footer component migrated
   - [✓] Menu component migrated
   - [✓] Home page content migrated
   - [✓] Unit tests created (≥80% coverage)
   - [✓] Integration tests created
   - [✓] Manual testing completed
   
   ## Files Modified/Created
   [List all files with brief description]
   
   ## Struts to Spring MVC Mapping
   [Document the translation]
   
   ## Known Issues / Future Work
   [List any pending items]
   ```

**Verification**:
- Documentation is complete and accurate
- All completed tasks are marked

**Dependencies**: All previous phases completed

---

### Task 5.2: Code Review Checklist
**Duration**: 20 minutes  
**Priority**: Medium

**Actions**:
1. Review code against quality standards:
   - [ ] No Struts imports remaining
   - [ ] All controllers use Spring annotations
   - [ ] All JSPs use Spring/JSTL tags (no Struts tags)
   - [ ] JavaDoc comments present on public classes/methods
   - [ ] Unit tests exist for all controllers
   - [ ] Integration tests cover main flows
   - [ ] Code follows naming conventions
   - [ ] No hardcoded values (use properties where appropriate)
   - [ ] Exception handling is appropriate
   - [ ] Logging is configured (if needed)

2. Run static analysis (optional):
   ```powershell
   mvn checkstyle:check
   mvn pmd:check
   ```

3. Create checklist document for review

**Verification**:
- All checklist items pass
- No critical issues found

**Dependencies**: All implementation tasks completed

---

### Task 5.3: Create Quick Start Guide
**Duration**: 25 minutes  
**Priority**: Low

**File**: `springmvcnewapp/docs/quickstart.md`

**Actions**:
1. Document how to build and run the application:
   ```markdown
   # Quick Start Guide - Spring MVC Home Page
   
   ## Prerequisites
   - Java 21 JDK
   - Maven 3.8+
   
   ## Build
   ```powershell
   cd springmvcnewapp
   mvn clean package
   ```
   
   ## Run Tests
   ```powershell
   mvn test
   ```
   
   ## Run Application
   ```powershell
   mvn jetty:run
   ```
   
   ## Access Application
   http://localhost:8080/springmvcnewapp/
   
   ## Verify Installation
   [Steps to verify]
   ```

2. Include troubleshooting section for common issues

**Verification**:
- Documentation is clear and complete
- Instructions work when followed

**Dependencies**: Task 4.2 (manual testing completed)

---

## Success Criteria Validation

### Functional Criteria
- [✓] Home page loads at "/" within 2 seconds
- [✓] Home page loads at "/index" within 2 seconds
- [✓] Header displays "Spring MVC Demo Application"
- [✓] Menu shows 3 navigation items (Home, User List, Add User)
- [✓] Footer displays copyright and framework links
- [✓] Main content displays welcome message and features
- [✓] Quick Start links are present and functional
- [✓] Layout structure preserved (header, menu, body, footer)

### Technical Criteria
- [✓] Maven build completes successfully
- [✓] All Struts dependencies removed
- [✓] Spring MVC dependencies added
- [✓] DispatcherServlet configured
- [✓] Tiles integration working
- [✓] Controller returns correct view name
- [✓] Unit test coverage ≥ 80%
- [✓] Integration tests pass
- [✓] No compilation errors
- [✓] No runtime errors in logs

### Code Quality Criteria
- [✓] No Struts imports in codebase
- [✓] All JSPs use Spring/JSTL tags
- [✓] Code follows naming conventions
- [✓] JavaDoc present on public classes/methods
- [✓] Tests are meaningful and pass

### Migration Criteria
- [✓] Original functionality preserved
- [✓] UI/UX unchanged (visual consistency)
- [✓] URL patterns preserved where possible
- [✓] Layout structure using Tiles maintained
- [✓] Inline CSS preserved

---

## Risk Management

### Risk 1: Tiles Integration Issues
**Probability**: Medium  
**Impact**: High  
**Mitigation**:
- Use known compatible versions (Tiles 3.0.8 + Spring MVC 5.x)
- Test Tiles configuration early in Phase 1
- Have fallback plan to use JSP includes if Tiles fails

### Risk 2: Java Version Compatibility
**Probability**: Low  
**Impact**: Medium  
**Mitigation**:
- Verify all dependencies support Java 21
- Test compilation early and often
- Document any version-specific workarounds

### Risk 3: View Resolution Problems
**Probability**: Medium  
**Impact**: Medium  
**Mitigation**:
- Configure both TilesViewResolver and InternalResourceViewResolver
- Test view resolution with different view names
- Add detailed logging for troubleshooting

### Risk 4: Test Coverage Below 80%
**Probability**: Low  
**Impact**: Medium  
**Mitigation**:
- Write tests concurrently with implementation
- Use JaCoCo to track coverage continuously
- Add tests for edge cases and error scenarios

---

## Timeline Estimate

| Phase | Duration | Start Dependency |
|-------|----------|------------------|
| Phase 0: Research | 2 hours | None |
| Phase 1: Infrastructure | 2 hours | Phase 0 complete |
| Phase 2: Controller | 1 hour | Phase 1 complete |
| Phase 3: View Layer | 3 hours | Phase 2 complete |
| Phase 4: Testing | 2 hours | Phase 3 complete |
| Phase 5: Documentation | 1.5 hours | Phase 4 complete |
| **Total** | **11.5 hours** | |

**Note**: Times are estimates for a single developer. Actual time may vary based on experience with Spring MVC and Tiles.

---

## Next Steps

After completing this implementation plan:

1. **Execute Implementation**:
   - Follow tasks in sequence
   - Verify each task before proceeding
   - Run `mvn clean compile` after each phase

2. **Break Down into Actionable Tasks**:
   - Use `speckit.tasks` to create detailed task list
   - Assign task IDs and priorities
   - Define task dependencies

3. **Begin Implementation**:
   - Use `speckit.implement` to generate code
   - Follow TDD approach (write tests first)
   - Commit code after each completed task

4. **Future Phases**:
   - Migrate User List functionality
   - Migrate User Form functionality
   - Implement service layer
   - Add database integration

---

## Appendix A: File Mapping

### Source to Target File Mapping

| Legacy (struts-demo) | New (springmvcnewapp) | Status |
|---------------------|----------------------|--------|
| `src/main/java/com/example/action/IndexAction.java` | `src/main/java/com/example/newapp/controller/HomeController.java` | Migrate |
| `src/main/resources/struts.xml` | `src/main/java/com/example/newapp/config/WebMvcConfig.java` | Reimplement |
| `src/main/webapp/WEB-INF/tiles.xml` | `src/main/webapp/WEB-INF/tiles/tiles.xml` | Copy & Modify |
| `src/main/webapp/WEB-INF/tiles/layout/base-layout.jsp` | `src/main/webapp/WEB-INF/jsp/layout/base-layout.jsp` | Copy |
| `src/main/webapp/WEB-INF/tiles/layout/header.jsp` | `src/main/webapp/WEB-INF/jsp/layout/header.jsp` | Migrate |
| `src/main/webapp/WEB-INF/tiles/layout/footer.jsp` | `src/main/webapp/WEB-INF/jsp/layout/footer.jsp` | Migrate |
| `src/main/webapp/WEB-INF/tiles/layout/menu.jsp` | `src/main/webapp/WEB-INF/jsp/layout/menu.jsp` | Migrate |
| `src/main/webapp/WEB-INF/tiles/pages/home.jsp` | `src/main/webapp/WEB-INF/jsp/pages/home.jsp` | Migrate |
| `src/main/webapp/WEB-INF/web.xml` | `src/main/webapp/WEB-INF/web.xml` | Reimplement |
| `pom.xml` | `pom.xml` | Update |

---

## Appendix B: Command Reference

### Build Commands
```powershell
# Clean and compile
mvn clean compile

# Run all tests
mvn test

# Run tests with coverage
mvn clean test jacoco:report

# Package as WAR
mvn clean package

# Run with Jetty
mvn jetty:run

# Full build with verification
mvn clean verify
```

### Testing Commands
```powershell
# Run specific test class
mvn test -Dtest=HomeControllerTest

# Run with verbose output
mvn test -X

# Skip tests (not recommended)
mvn package -DskipTests
```

### Development Commands
```powershell
# Format code (if formatter plugin configured)
mvn formatter:format

# Check code style
mvn checkstyle:check

# Run static analysis
mvn pmd:check
```

---

**Plan Status**: Ready for task breakdown and implementation  
**Next Agent**: speckit.tasks (to create actionable task list)  
**Estimated Completion**: 11.5 hours of development time
