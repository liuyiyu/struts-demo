# Code Migration Prompt: Struts and JSP to Spring MVC

## Migration Request

Migrate this codebase from **Struts 2 and JSP** to **Spring MVC**, focusing **exclusively** on code-level changes required for successful compilation.

## Current Architecture Analysis

The application is a user management system with the following Struts 2 components:

### Current Struts 2 Implementation:
- **Actions**: `IndexAction`, `UserAction` (extends ActionSupport)
- **Configuration**: `struts.xml` with action mappings
- **Dependencies**: Struts 2.5.30, Struts convention plugin, Struts config browser plugin
- **Views**: JSP files with Struts tags (`<s:form>`, `<s:textfield>`, `<s:iterator>`, etc.)
- **Web Configuration**: `web.xml` with StrutsPrepareAndExecuteFilter
- **Service Layer**: `UserService` (independent, can be reused)
- **Model**: `User` POJO (independent, can be reused)

## Scope

- ✅ Replace Struts 2 Actions with Spring MVC Controllers
- ✅ Update Maven dependencies (remove Struts, add Spring MVC)
- ✅ Replace Struts configuration with Spring MVC configuration
- ✅ Update web.xml for Spring DispatcherServlet
- ✅ Convert JSP files from Struts tags to Spring Form tags and JSTL
- ✅ Implement Spring MVC view resolution
- ✅ Add Spring dependency injection for services
- ❌ No infrastructure setup (assumed to be handled separately)
- ❌ No testing beyond compilation verification
- ❌ No deployment considerations

## Success Criteria

1. Codebase compiles successfully with Spring MVC
2. All Struts 2 dependencies and imports are replaced
3. All JSP files use Spring Form tags instead of Struts tags
4. Spring MVC controllers handle all user operations
5. All migration tasks are tracked and completed

## Execution Process

1. Analyze the codebase to identify all Struts 2 usages
2. Create a `progress.md` file to track changes with checkmarks
3. Execute migration tasks systematically:
   - Update Maven dependencies (pom.xml)
   - Replace Struts Actions with Spring Controllers
   - Create Spring MVC configuration
   - Update web.xml for Spring DispatcherServlet
   - Convert JSP files to use Spring Form tags
   - Add Spring service configuration and dependency injection
4. Verify compilation after each step is REQUIRED
5. Mark tasks as completed: [ ] → [✓]
6. Continue until all tasks are complete and build succeeds

## Specific Migration Tasks

### 1. Maven Dependencies
- Remove: struts2-core, struts2-convention-plugin, struts2-config-browser-plugin
- Add: spring-webmvc, spring-context, spring-web, spring-core

### 2. Controller Migration
- Convert `IndexAction` → Spring `@Controller` with `@RequestMapping`
- Convert `UserAction` methods → Spring `@RequestMapping` methods
- Replace ActionSupport error/message handling with Spring Model attributes
- Handle redirects with Spring RedirectAttributes

### 3. Configuration Files
- Replace `struts.xml` with Spring MVC configuration (Java-based or XML)
- Update `web.xml` to use Spring DispatcherServlet instead of Struts filter
- Configure ViewResolver for JSP resolution

### 4. JSP View Updates
- Replace `<s:form>` with `<form:form>` (Spring Form tags)
- Replace `<s:textfield>` with `<form:input>`
- Replace `<s:iterator>` with `<c:forEach>` (JSTL)
- Replace `<s:property>` with `${...}` EL expressions
- Replace `<s:url>` with `<c:url>` or Spring URL helpers
- Update error handling from Struts field errors to Spring binding errors

### 5. Service Integration
- Add Spring `@Service` annotation to UserService
- Implement dependency injection in controllers using `@Autowired`
- Consider converting UserService to use Spring's singleton pattern

## Progress Tracking

Maintain a `progress.md` file with:
- [ ] Task description (with files modified)
- [ ] Verification step  
- [ ] Completion status

## Build Verification

After each step you are REQUIRED to:
```powershell
mvn clean compile
# Report success/failure
```

For full application testing:
```powershell
mvn clean package
# Test with: mvn jetty:run
```

## Key Files to Modify

1. **pom.xml** - Update dependencies
2. **src/main/java/com/example/action/** - Convert to controllers
3. **src/main/webapp/WEB-INF/web.xml** - Spring configuration
4. **src/main/resources/** - Add Spring configuration files
5. **src/main/webapp/*.jsp** - Update JSP syntax
6. **src/main/java/com/example/service/UserService.java** - Add Spring annotations

Do not pause for confirmation between steps. Continue methodically until all Struts 2 code is replaced with Spring MVC and the build compiles successfully.