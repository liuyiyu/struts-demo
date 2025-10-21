# Code Migration Prompt: Struts and JSP to Spring Boot and Node.js

## Migration Request

Migrate this codebase from **Struts and JSP** to **Spring Boot and Node.js**, focusing **exclusively** on code-level changes required for successful compilation.

## Current Codebase Analysis

This is a Struts 2.5.30 application with the following key components:

### Backend (Java - to migrate to Spring Boot)
- **Framework**: Struts 2 with convention plugin
- **Actions**: `UserAction.java`, `IndexAction.java` extending `ActionSupport`
- **Services**: `UserService.java` (singleton pattern with H2 database)
- **Models**: `User.java` POJO
- **Configuration**: `struts.xml` with action mappings
- **Database**: H2 in-memory database with JDBC
- **Build**: Maven with WAR packaging

### Frontend (JSP - to migrate to Node.js)
- **View Technology**: JSP with Struts tags (`<s:property>`, `<s:iterator>`, `<s:form>`)
- **Pages**: `index.jsp`, `user-list.jsp`, `user-form.jsp`
- **Common Components**: `header.jsp`, `footer.jsp`
- **Styling**: Embedded CSS with responsive design

## Scope

- ✅ Replace Struts actions with Spring Boot REST controllers
- ✅ Convert Struts service layer to Spring Boot services with dependency injection
- ✅ Replace JSP pages with Node.js frontend (React/Express recommended)
- ✅ Convert H2 JDBC operations to Spring Data JPA
- ✅ Update Maven configuration for Spring Boot
- ✅ Create package.json and Node.js project structure
- ✅ Replace Struts form validation with Spring Boot validation
- ✅ Convert action mappings to REST endpoints
- ❌ No infrastructure setup (assumed to be handled separately)
- ❌ No testing beyond compilation verification
- ❌ No deployment considerations

## Success Criteria

1. Spring Boot application compiles and starts successfully
2. Node.js frontend builds and runs successfully
3. All Struts and JSP dependencies are replaced
4. Database operations work with Spring Data JPA
5. Frontend communicates with backend via REST APIs
6. All migration tasks are tracked and completed

## Execution Process

1. Analyze the current Struts codebase structure
2. Create a `progress.md` file to track changes with checkmarks
3. Execute migration tasks systematically:

   **Phase 1: Spring Boot Backend Migration**
   - Convert Maven `pom.xml` from WAR to Spring Boot JAR with starter dependencies
   - Replace Struts actions with Spring Boot REST controllers
   - Convert `UserService` to use Spring Data JPA instead of raw JDBC
   - Update `User` model with JPA annotations
   - Replace `struts.xml` with Spring Boot application properties
   - Remove `web.xml` (Spring Boot auto-configuration)

   **Phase 2: Node.js Frontend Migration**
   - Create `package.json` for Node.js project
   - Set up React/Express project structure
   - Convert JSP pages to React components
   - Replace Struts forms with React forms
   - Implement API calls to Spring Boot backend
   - Convert shared components (header/footer) to React components

4. Verify compilation after each step is REQUIRED
5. Mark tasks as completed: [ ] → [✓]
6. Continue until all tasks are complete and both applications build successfully

## Specific Migration Mappings

### Struts to Spring Boot
```
UserAction.java → UserController.java (REST endpoints)
UserService.java → UserService.java (Spring @Service)
struts.xml → application.properties + @RequestMapping
ActionSupport → ResponseEntity<T>
H2 JDBC → Spring Data JPA with H2
```

### JSP to Node.js/React
```
user-list.jsp → UserList.jsx component
user-form.jsp → UserForm.jsx component
index.jsp → App.jsx with routing
Struts tags → React JSX and state management
Form submission → Axios/Fetch API calls
```

## Progress Tracking

Maintain a `progress.md` file with:
- [ ] Task description (with files modified)
- [ ] Verification step
- [ ] Completion status

Example format:
```
## Backend Migration
- [ ] Convert pom.xml to Spring Boot (pom.xml)
- [ ] Create UserController from UserAction (UserController.java)
- [ ] Implement Spring Data JPA (UserRepository.java, User.java)

## Frontend Migration  
- [ ] Create package.json (package.json)
- [ ] Setup React project structure (src/, public/)
- [ ] Convert user-list.jsp to React component (UserList.jsx)
```

## Build Verification

After each step you are REQUIRED to:

**For Spring Boot:**
```bash
mvn clean compile
mvn spring-boot:run
```

**For Node.js:**
```bash
npm install
npm run build
npm start
```

Report success/failure after each verification step.

## Key Dependencies to Replace

**Remove (Struts/JSP):**
- struts2-core
- struts2-convention-plugin
- javax.servlet.jsp-api
- jstl

**Add (Spring Boot):**
- spring-boot-starter-web
- spring-boot-starter-data-jpa
- spring-boot-starter-validation
- h2 (keep for consistency)

**Add (Node.js):**
- react
- react-dom
- axios
- express (if using Express server)

Do not pause for confirmation between steps. Continue methodically until all Struts and JSP code is replaced with Spring Boot and Node.js and both applications compile successfully.