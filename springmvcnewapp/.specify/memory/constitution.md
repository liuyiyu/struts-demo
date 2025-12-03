# Spring MVC Migration Constitution

## Document Purpose
This constitution establishes the foundational principles, architectural patterns, code conventions, and quality standards for migrating the Struts 2 application to Spring MVC. All migration agents and implementation activities must adhere to these principles.

---

## Core Principles

### I. New Implementation, Not Modification
This is a **complete rewrite** using Spring MVC patterns, not a modification of existing Struts code.
- Legacy code (`struts-demo`) is READ-ONLY for understanding business logic and requirements
- All new code goes into `springmvcnewapp` workspace
- Reuse existing infrastructure where available

### II. Workspace Boundaries (NON-NEGOTIABLE)
**struts-demo** - Legacy Struts 2 application
- Purpose: READ-ONLY REFERENCE
- Package: `com.example.*`
- **WARNING: DO NOT MODIFY files in this workspace**

**springmvcnewapp** - New Spring MVC application
- Purpose: ACTIVE DEVELOPMENT - Target for all new code
- Package: `com.example.newapp.*`
- Technology: Spring MVC with Jakarta namespace, Java 21

### III. Strict MVC Architecture
- **Controller Layer**: Handle HTTP requests, form binding, validation
- **Service Layer**: Business logic, transactional boundaries
- **Model Layer**: POJOs with no framework dependencies
- Dependency injection via Spring `@Autowired` (constructor injection preferred)

### IV. Test-First Approach (80% Coverage Required)
- **Unit Tests**: All service layer methods (JUnit 5, Mockito)
- **Integration Tests**: Controller endpoints with MockMvc
- Tests must pass before marking tasks complete
- Coverage verification mandatory

### V. Incremental Migration with Verification
After EACH migration step:
```powershell
mvn clean compile  # Mandatory verification
```
- Mark tasks in `progress.md`: `[ ]` → `[✓]`
- Commit after each logical step
- Do not proceed if build fails

## Technology Stack

### Core Technologies
- **Framework**: Spring MVC with Jakarta namespace
- **Java Version**: Java 21
- **View Technology**: JSP with Spring Form tags and JSTL
- **Build Tool**: Maven
- **Testing**: JUnit 5, Mockito

### Architecture Components
- **Configuration**: Java-based (WebMvcConfig, WebSecurityConfig, RemotingConfig)
- **View Resolution**: JSP-based with Spring ViewResolver
- **No Apache Tiles**: Use JSP includes/fragments

## Code Conventions

### Package Structure
```
com.example.newapp/
├── config/              # Spring configuration classes
├── controller/          # Spring MVC Controllers
├── service/             # Business services
│   └── impl/           # Service implementations
├── model/              # Domain models (POJOs)
├── repository/         # Data access layer
├── dto/                # Data Transfer Objects
├── validator/          # Custom validators
└── exception/          # Custom exceptions
```

### Naming Conventions
- **Controllers**: `[Entity]Controller` (e.g., `UserController`)
- **Services**: `[Entity]Service` (interface), `[Entity]ServiceImpl` (implementation)
- **Models**: Plain names (e.g., `User`, `Order`)
- **DTOs**: `[Purpose]DTO` or `[Purpose]Form` (e.g., `UserFormDTO`)

### Method Naming
- **Controllers**: Verb-based (`showUserList`, `createUser`, `updateUser`)
- **Services**: Business action-based (`registerUser`, `processOrder`)
- **Repositories**: Query-based (`findById`, `findAll`, `save`)

## Spring MVC Implementation Standards

### Controller Pattern
```java
@Controller
@RequestMapping("/users")
public class UserController {
    
    private final UserService userService;
    
    @Autowired  // Constructor injection preferred
    public UserController(UserService userService) {
        this.userService = userService;
    }
    
    @GetMapping
    public String listUsers(Model model) {
        model.addAttribute("users", userService.findAll());
        return "user-list";
    }
    
    @PostMapping
    public String createUser(@Valid @ModelAttribute("user") User user,
                            BindingResult result,
                            RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "user-form";
        }
        userService.save(user);
        redirectAttributes.addFlashAttribute("message", "Success");
        return "redirect:/users";
    }
}
```

### Service Pattern
```java
@Service
public class UserServiceImpl implements UserService {
    
    private final UserRepository userRepository;
    
    @Autowired
    public UserServiceImpl(UserRepository userRepository) {
        this.userRepository = userRepository;
    }
    
    @Override
    @Transactional
    public void save(User user) {
        userRepository.save(user);
    }
}
```

### View Technology Migration

#### Struts to Spring Tag Mapping
| Struts Tag | Spring MVC Equivalent |
|------------|----------------------|
| `<s:form>` | `<form:form>` |
| `<s:textfield>` | `<form:input>` |
| `<s:password>` | `<form:password>` |
| `<s:select>` | `<form:select>` |
| `<s:checkbox>` | `<form:checkbox>` |
| `<s:textarea>` | `<form:textarea>` |
| `<s:property>` | `${...}` (EL) |
| `<s:iterator>` | `<c:forEach>` (JSTL) |
| `<s:if>` | `<c:if>` (JSTL) |
| `<s:url>` | `<c:url>` |

#### JSP Structure
```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<form:form method="post" modelAttribute="user" action="/users">
    <form:input path="name" />
    <form:errors path="name" cssClass="error" />
    <button type="submit">Submit</button>
</form:form>

<jsp:include page="/WEB-INF/jsp/common/footer.jsp"/>
```

## Testing Standards

### Test Structure
```
src/test/java/com/example/newapp/
├── controller/          # MockMvc integration tests
├── service/             # Mockito unit tests
└── integration/         # Full integration tests
```

### Test Naming
- Classes: `[ClassName]Test`
- Methods: `shouldDoSomething_whenCondition` or `testMethod_scenario_expectedResult`

### Test Example
```java
@ExtendWith(MockitoExtension.class)
class UserServiceTest {
    
    @Mock
    private UserRepository userRepository;
    
    @InjectMocks
    private UserServiceImpl userService;
    
    @Test
    void shouldFindAllUsers_whenUsersExist() {
        // Arrange
        List<User> users = Arrays.asList(new User(), new User());
        when(userRepository.findAll()).thenReturn(users);
        
        // Act
        List<User> result = userService.findAll();
        
        // Assert
        assertEquals(2, result.size());
        verify(userRepository).findAll();
    }
}
```

## Configuration Management

### Maven Dependencies (pom.xml)
**Remove**: struts2-core, struts2-convention-plugin, struts2-config-browser-plugin, struts2-tiles-plugin

**Add**: spring-webmvc, spring-context, spring-web, spring-core, spring-test, jakarta.servlet-api, jakarta.servlet.jsp.jstl-api

### Web Configuration (web.xml)
Replace Struts FilterDispatcher with Spring DispatcherServlet:
```xml
<servlet>
    <servlet-name>dispatcher</servlet-name>
    <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
    <load-on-startup>1</load-on-startup>
</servlet>
<servlet-mapping>
    <servlet-name>dispatcher</servlet-name>
    <url-pattern>/</url-pattern>
</servlet-mapping>
```

### Spring MVC Configuration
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
        return resolver;
    }
}
```

## Migration Execution Workflow

### Systematic Process
1. Update Maven dependencies (pom.xml)
2. Create Spring configuration classes
3. Migrate controllers (one at a time)
4. Migrate service layer
5. Update JSP views
6. Verify compilation: `mvn clean compile` (MANDATORY)
7. Run tests: `mvn test`
8. Update `progress.md` with checkmarks

### Progress Tracking
Maintain `progress.md` with:
- `[ ]` Task description (files modified)
- `[ ]` Verification step
- `[✓]` Completion status

## Success Criteria

Migration complete when:
1. ✅ `mvn clean compile` succeeds without errors
2. ✅ All Struts 2 dependencies/imports removed
3. ✅ All Actions converted to Spring Controllers
4. ✅ All JSP files use Spring Form tags and JSTL
5. ✅ Apache Tiles removed (replaced with JSP includes)
6. ✅ Services use Spring DI
7. ✅ 80% test coverage achieved
8. ✅ `mvn clean package` creates deployable WAR
9. ✅ All tasks in `progress.md` marked complete

## Governance

### Authority
- This constitution is the **authoritative source** for all migration decisions
- All agents must reference this document for consistency
- Conflicts: Refer to constitution → GUIDELINE.md → Spring MVC best practices

### Agent Responsibilities
- **All agents**: Reference constitution for consistency
- **Implementation agents**: Verify build after changes
- **Testing agents**: Ensure 80% coverage
- **Documentation agents**: Update progress tracking

### Quality Standards
- Follow Java coding conventions
- Meaningful names, focused methods (single responsibility)
- JavaDoc for public APIs
- Descriptive commit messages
- Atomic, focused commits

**Version**: 1.0 | **Ratified**: 2025-12-02 | **Last Amended**: 2025-12-02
