# Tasks: Spring MVC Home Page Migration

**Feature**: Migrate Struts Index/Home Page to Spring MVC  
**Version**: 1.0  
**Created**: December 3, 2025  
**Estimated Duration**: 11.5 hours  
**Total Tasks**: 32

---

## Task Summary

| Phase | Task Count | Duration | Parallelizable |
|-------|-----------|----------|----------------|
| Phase 1: Setup | 4 | 2 hours | 1 |
| Phase 2: Foundational | 4 | 2 hours | 0 |
| Phase 3: US-01 Home Access | 3 | 1.5 hours | 1 |
| Phase 4: US-02 Layout Components | 5 | 2 hours | 4 |
| Phase 5: US-03 Navigation | 2 | 0.75 hours | 1 |
| Phase 6: US-04 Feature Information | 2 | 0.75 hours | 1 |
| Phase 7: US-05 Responsive Design | 3 | 1.5 hours | 2 |
| Phase 8: Testing & Validation | 6 | 2 hours | 2 |
| Phase 9: Documentation | 3 | 1 hour | 3 |
| **Total** | **32** | **11.5 hours** | **15** |

---

## Dependencies & Execution Order

### Story Dependency Graph
```
Setup (Phase 1)
    ↓
Foundational (Phase 2)
    ↓
    ├─→ US-01: Home Access (Phase 3) [INDEPENDENT - Can implement first]
    │       ↓
    ├─→ US-02: Layout Components (Phase 4) [Depends on US-01 structure]
    │       ↓
    ├─→ US-03: Navigation (Phase 5) [Depends on US-02 menu component]
    │       ↓
    ├─→ US-04: Feature Info (Phase 6) [Depends on US-02 layout]
    │       ↓
    └─→ US-05: Responsive Design (Phase 7) [Depends on all layout components]
            ↓
    Testing & Validation (Phase 8) [Depends on all implementation]
            ↓
    Documentation (Phase 9) [Can start anytime after Phase 4]
```

### Critical Path
Setup → Foundational → US-01 → US-02 → US-03/US-04/US-05 → Testing → Documentation

### Parallel Opportunities by Phase

**Phase 1 (Setup)**:
- T002 can start immediately after T001

**Phase 2 (Foundational)**:
- No parallelization (sequential configuration dependencies)

**Phase 3 (US-01)**:
- T009 (controller test) can be written in parallel with T008 (controller)

**Phase 4 (US-02)**:
- T011, T012, T013, T014 (all JSP components) can be done in parallel after T010 (tiles config)

**Phase 5-7 (US-03 to US-05)**:
- Each phase tasks are small; limited parallel benefit

**Phase 8 (Testing)**:
- T025 (manual testing) and T026 (coverage) can overlap
- T023, T024 can be written in parallel

**Phase 9 (Documentation)**:
- T027, T028, T029 can all be done in parallel

---

## Implementation Strategy

### MVP Scope
**Minimum Viable Product**: Complete Phase 1-3 (US-01 only)
- Provides working home page with basic controller
- Demonstrates Spring MVC + Tiles integration
- Validates technical approach
- Estimated: 3.5 hours

### Incremental Delivery
1. **Iteration 1**: Phases 1-3 (US-01) - Basic home page working
2. **Iteration 2**: Phase 4 (US-02) - Add complete layout with components
3. **Iteration 3**: Phases 5-7 (US-03 to US-05) - Add navigation and polish
4. **Iteration 4**: Phase 8-9 - Testing and documentation

### Testing Strategy
- Unit tests for controller (Phase 3)
- Integration tests after each user story phase
- End-to-end testing in Phase 8
- Minimum 80% code coverage requirement

---

## Phase 1: Setup & Project Structure

**Goal**: Initialize Spring MVC project structure and configure Maven dependencies

**Duration**: 2 hours

### Tasks

- [X] T001 Create project directory structure in springmvcnewapp workspace (src/main/java/com/example/newapp/{config,controller}, src/main/webapp/WEB-INF/{jsp/{layout,pages},tiles}, src/test/java/com/example/newapp/controller, src/main/resources)

- [X] T002 [P] Create placeholder application.properties in src/main/resources (empty file for future configuration)

- [X] T003 Configure Maven pom.xml with project properties (Java 21, Spring 5.3.30, Tiles 3.0.8), add Spring MVC dependencies (spring-webmvc, spring-context, spring-web, spring-core), add Tiles dependencies (tiles-jsp, tiles-servlet, tiles-core), add Servlet/JSP APIs (provided scope), add JSTL, add testing dependencies (JUnit 5, Mockito, Spring Test), remove any Struts dependencies, configure Maven compiler plugin for Java 21, configure Maven war plugin

- [X] T004 Verify Maven configuration by running 'mvn clean compile' from springmvcnewapp directory (should complete without errors)

**Verification**:
- Directory structure matches plan
- pom.xml compiles successfully
- All required dependencies present

---

## Phase 2: Foundational Infrastructure

**Goal**: Configure Spring MVC core infrastructure and Tiles integration

**Duration**: 2 hours

**Prerequisites**: Phase 1 complete

### Tasks

- [X] T005 Create web.xml in src/main/webapp/WEB-INF with Servlet 4.0 schema, configure DispatcherServlet with contextClass (AnnotationConfigWebApplicationContext), contextConfigLocation (com.example.newapp.config), servlet-mapping to "/" URL pattern, set welcome-file to "index", configure session-timeout to 30 minutes

- [X] T006 Create WebMvcConfig.java in src/main/java/com/example/newapp/config with @Configuration and @EnableWebMvc, implement WebMvcConfigurer, add @ComponentScan(basePackages = "com.example.newapp")

- [X] T007 Configure view resolvers in WebMvcConfig.java: create TilesConfigurer bean (definitions="/WEB-INF/tiles/tiles.xml", checkRefresh=true), create TilesViewResolver bean (order=1), create InternalResourceViewResolver bean (prefix="/WEB-INF/jsp/", suffix=".jsp", order=2), add addResourceHandlers method for "/static/**" resources

- [X] T008 Verify Spring MVC configuration by running 'mvn clean compile' (should compile without errors)

**Verification**:
- web.xml is well-formed
- WebMvcConfig.java compiles
- No dependency injection errors
- DispatcherServlet configured correctly

---

## Phase 3: User Story 01 - Home Page Access

**User Story**: US-01 - Access Home Page as Entry Point  
**Goal**: Implement basic controller to handle home page requests at "/" and "/index"  
**Duration**: 1.5 hours  
**Prerequisites**: Phase 2 complete

**Independent Test Criteria**:
- [ ] GET request to "/" returns HTTP 200
- [ ] GET request to "/index" returns HTTP 200
- [ ] Controller returns view name "home"
- [ ] View name resolves to Tiles definition
- [ ] Page loads within 2 seconds

### Tasks

- [X] T009 [US1] Create HomeController.java in src/main/java/com/example/newapp/controller with @Controller annotation, implement @GetMapping for "/" and "/index" paths, return view name "home", add JavaDoc comments for class and method

- [X] T010 [P] [US1] Create HomeControllerTest.java in src/test/java/com/example/newapp/controller with JUnit 5, test home() method returns "home" view name, add @BeforeEach setup method

- [X] T011 [US1] Verify controller compiles and tests pass by running 'mvn clean test' (controller test should pass)

**Verification**:
- HomeController compiles successfully
- Unit test passes
- Controller properly annotated
- Method signature correct

---

## Phase 4: User Story 02 - Layout Components

**User Story**: US-02 - View Application Layout with Consistent Components  
**Goal**: Implement Tiles-based layout with header, menu, body, footer  
**Duration**: 2 hours  
**Prerequisites**: Phase 3 complete

**Independent Test Criteria**:
- [ ] Base layout template exists and compiles
- [ ] Header displays "Spring MVC Demo Application"
- [ ] Footer displays copyright and framework links
- [ ] Menu shows 3 navigation items
- [ ] Tiles definitions resolve correctly
- [ ] Layout structure preserved (header, menu, body, footer)

### Tasks

- [X] T012 [US2] Create tiles.xml in src/main/webapp/WEB-INF/tiles with baseLayout definition (template="/WEB-INF/jsp/layout/base-layout.jsp", attributes: title="Spring MVC Demo", header, menu, body, footer), create "home" definition extending baseLayout (title="Home - Spring MVC Demo", body="/WEB-INF/jsp/pages/home.jsp")

- [X] T013 [P] [US2] Copy and migrate base-layout.jsp from struts-demo to src/main/webapp/WEB-INF/jsp/layout/base-layout.jsp, add Tiles taglib directive, keep Tiles insertAttribute tags unchanged, preserve HTML structure and inline CSS

- [X] T014 [P] [US2] Copy and migrate header.jsp from struts-demo to src/main/webapp/WEB-INF/jsp/layout/header.jsp, add JSP page directive, update text: "Struts Demo Application" → "Spring MVC Demo Application", update framework identification: "Apache Struts 2 with Tiles" → "Spring MVC with Tiles", preserve inline styling

- [X] T015 [P] [US2] Copy and migrate footer.jsp from struts-demo to src/main/webapp/WEB-INF/jsp/layout/footer.jsp, add JSP page directive, update copyright text to "Spring MVC Demo Application", update framework references from Struts to Spring MVC, update documentation links (remove Struts link, add Spring Framework link, keep Tiles link), preserve inline styling

- [X] T016 [P] [US2] Copy and migrate menu.jsp from struts-demo to src/main/webapp/WEB-INF/jsp/layout/menu.jsp, add JSP page directive and JSTL core taglib, convert Struts <s:a> tags to HTML <a> tags with <c:url> for URL generation, update navigation links (Home: <c:url value='/'/>, User List: <c:url value='/users'/>, Add User: <c:url value='/users/new'/>), update Quick Info section (Framework: Spring MVC 5.x), preserve inline styles and hover effects

**Verification**:
- All JSP files compile without errors
- tiles.xml is well-formed
- Tiles definitions reference correct file paths
- No Struts tags remain in JSPs
- Text content updated to Spring MVC

---

## Phase 5: User Story 03 - Navigation Menu

**User Story**: US-03 - Navigate Using Sidebar Menu  
**Goal**: Ensure menu navigation links work correctly  
**Duration**: 0.75 hours  
**Prerequisites**: Phase 4 Task T016 complete

**Independent Test Criteria**:
- [ ] Menu displays 3 items with icons
- [ ] Hover effects work on menu items
- [ ] Home link navigates to "/" or "/index"
- [ ] User List link generates correct URL "/users"
- [ ] Add User link generates correct URL "/users/new"
- [ ] All links use JSTL <c:url> tag

### Tasks

- [X] T017 [P] [US3] Verify menu.jsp navigation links generate correct URLs by inspecting rendered HTML (Home: "/", User List: "/users" or "/user-list", Add User: "/users/new" or "/user-form"), ensure all <c:url> tags are properly closed

- [X] T018 [US3] Test menu hover effects by adding CSS validation (background color changes on hover, cursor changes to pointer), verify inline styles preserved

**Verification**:
- JSTL <c:url> tags generate correct paths
- Hover effects work in browser
- Icons display correctly
- No broken links

---

## Phase 6: User Story 04 - Feature Information

**User Story**: US-04 - View Feature Information and Quick Start  
**Goal**: Display feature cards and quick start links on home page  
**Duration**: 0.75 hours  
**Prerequisites**: Phase 4 Task T012 (tiles.xml) complete

**Independent Test Criteria**:
- [ ] Welcome message displays correctly
- [ ] Features card shows all 5 features with checkmarks
- [ ] Quick Start card shows 2 action links
- [ ] About panel displays Tiles integration information
- [ ] All links use JSTL <c:url> for URL generation

### Tasks

- [X] T019 [P] [US4] Copy and migrate home.jsp from struts-demo to src/main/webapp/WEB-INF/jsp/pages/home.jsp, add JSP page directive and JSTL core taglib, update welcome text: "Welcome to Struts Demo Application" → "Welcome to Spring MVC Demo Application", update framework references from "Apache Struts 2" to "Spring MVC"

- [X] T020 [US4] Convert Struts tags to JSTL in home.jsp Quick Start section: convert <s:a action="user-list"> to <a href="<c:url value='/users'/>">View Users →</a>, convert <s:a action="user-form"> to <a href="<c:url value='/users/new'/>">Add New User →</a>, update Features list (change "Struts 2 Framework" to "Spring MVC Framework"), update About section framework references, preserve all inline styles and layout structure

**Verification**:
- home.jsp compiles without errors
- All Struts tags converted to JSTL
- Text content updated
- Quick Start links correct
- Layout and styling preserved

---

## Phase 7: User Story 05 - Responsive Design

**User Story**: US-05 - Experience Responsive Design and Styling  
**Goal**: Ensure responsive layout and proper styling across devices  
**Duration**: 1.5 hours  
**Prerequisites**: Phase 4 complete (all layout components)

**Independent Test Criteria**:
- [ ] Layout adapts to desktop (≥1200px), tablet (768-1199px), mobile (<768px)
- [ ] Color scheme matches specifications
- [ ] Text has sufficient contrast (WCAG AA)
- [ ] Touch targets ≥44x44px on mobile
- [ ] No horizontal scrolling on any viewport size

### Tasks

- [X] T021 [P] [US5] Verify color scheme in all JSP files matches specification: header/footer (#2c3e50), sidebar (#34495e), accent blue (#3498db), background gray (#ecf0f1), verify text contrast meets WCAG AA standards

- [X] T022 [P] [US5] Validate responsive design: verify viewport meta tag in base-layout.jsp, check flexbox layout CSS, validate max-width constraints (main content 800px, sidebar 250px), ensure feature cards use grid layout with responsive breakpoints

- [X] T023 [US5] Test mobile-specific requirements: verify touch targets (links, buttons) are at least 44x44px, ensure content stacks properly on narrow viewports, validate menu adapts for mobile (collapse or vertical stack), test with browser DevTools mobile emulation

**Verification**:
- Color scheme correct across all pages
- Layout adapts at breakpoints
- No layout breaking on mobile
- WCAG AA contrast ratios met
- Touch targets adequate size

---

## Phase 8: Testing & Validation

**Goal**: Comprehensive testing and quality validation  
**Duration**: 2 hours  
**Prerequisites**: Phases 3-7 complete (all implementation)

**Test Coverage Target**: ≥80% code coverage

### Tasks

- [X] T024 [P] Create HomeControllerIntegrationTest.java in src/test/java/com/example/newapp/controller with @SpringJUnitWebConfig(classes=WebMvcConfig.class), setup MockMvc with WebApplicationContext, test GET "/" returns status 200 and view name "home", test GET "/index" returns status 200 and view name "home"

- [X] T025 [P] Create HomePageIntegrationTest.java in src/test/java/com/example/newapp/integration with complete request flow tests, test view resolution (Tiles definition "home"), test controller + view layer integration

- [X] T026 Configure JaCoCo Maven plugin in pom.xml (version 0.8.10) with prepare-agent, report, and check executions, set minimum line coverage to 80% (0.80), configure rules for PACKAGE element with COVEREDRATIO counter

- [X] T027 Run integration tests with 'mvn clean test' and verify all tests pass (HomeControllerTest, HomeControllerIntegrationTest, HomePageIntegrationTest should all pass)

- [X] T028 [P] Generate and review code coverage report with 'mvn jacoco:report', open target/site/jacoco/index.html, verify HomeController coverage ≥80%, verify overall package coverage ≥80%, add missing tests if coverage below threshold

- [X] T029 Configure Jetty Maven plugin in pom.xml (version 11.0.15) with httpConnector port 8080 and contextPath "/springmvcnewapp", perform manual testing: build with 'mvn clean package', start server with 'mvn jetty:run', test checklist (access http://localhost:8080/springmvcnewapp/, verify page loads, check header/footer/menu, test navigation links, verify responsive design at different viewports, check browser console for errors, verify hover effects, test browser back button, check page load time <2s, run accessibility audit), stop server after testing

**Verification**:
- All unit tests pass
- All integration tests pass
- Code coverage ≥80%
- Manual testing checklist complete
- No console errors
- Page renders correctly

---

## Phase 9: Documentation & Polish

**Goal**: Complete migration documentation and final cleanup  
**Duration**: 1 hour  
**Prerequisites**: Phase 8 complete

### Tasks

- [X] T030 [P] Create migration-progress.md in springmvcnewapp/docs with completed components checklist (Maven dependencies, Spring MVC config, DispatcherServlet, Tiles integration, HomeController, all JSP components, tests), list all files modified/created with descriptions, document Struts to Spring MVC mapping, note any known issues or future work

- [X] T031 [P] Create code-review-checklist.md in springmvcnewapp/docs with quality standards: no Struts imports, all controllers use Spring annotations, all JSPs use Spring/JSTL tags, JavaDoc comments present, unit tests exist, integration tests cover main flows, code follows naming conventions, no hardcoded values, exception handling appropriate

- [X] T032 [P] Create quickstart.md in springmvcnewapp/docs with build instructions (mvn clean package), run instructions (mvn jetty:run), test instructions (mvn test), access URL (http://localhost:8080/springmvcnewapp/), verification steps, troubleshooting section for common issues

**Verification**:
- All documentation files created
- Documentation is accurate and complete
- Instructions can be followed successfully
- No outstanding issues undocumented

---

## Task Execution Guidelines

### Before Starting
1. Ensure all prerequisites are met
2. Read related specification sections
3. Review plan phase details
4. Check constitution for patterns

### During Execution
1. Follow task order (respect dependencies)
2. Run 'mvn clean compile' after each configuration change
3. Run 'mvn test' after creating/modifying tests
4. Mark tasks complete immediately after verification
5. Document any issues or deviations

### After Each Phase
1. Verify all phase tasks complete
2. Run full build: 'mvn clean verify'
3. Check test coverage
4. Review code quality
5. Update progress documentation

### Parallel Execution Tips
- Tasks marked [P] can be done in parallel
- Different files = safe to parallelize
- Same file = must be sequential
- Tests can often be written in parallel with implementation
- Documentation tasks are highly parallelizable

---

## Quality Gates

### Phase Completion Criteria

**Phase 1 (Setup)**:
- [ ] Directory structure created
- [ ] pom.xml compiles successfully
- [ ] All dependencies resolved

**Phase 2 (Foundational)**:
- [ ] web.xml well-formed
- [ ] WebMvcConfig.java compiles
- [ ] Spring context loads without errors
- [ ] Tiles configuration valid

**Phase 3 (US-01)**:
- [ ] HomeController compiles
- [ ] Controller test passes
- [ ] Returns correct view name

**Phase 4 (US-02)**:
- [ ] All JSP files compile
- [ ] tiles.xml well-formed
- [ ] No Struts tags remain
- [ ] Layout structure preserved

**Phase 5 (US-03)**:
- [ ] Navigation links correct
- [ ] Hover effects work
- [ ] JSTL <c:url> used consistently

**Phase 6 (US-04)**:
- [ ] Home page content displays
- [ ] Quick Start links work
- [ ] Features list complete

**Phase 7 (US-05)**:
- [ ] Color scheme correct
- [ ] Responsive at all breakpoints
- [ ] WCAG AA compliance

**Phase 8 (Testing)**:
- [ ] All tests pass
- [ ] Coverage ≥80%
- [ ] Manual testing complete
- [ ] No console errors

**Phase 9 (Documentation)**:
- [ ] All docs created
- [ ] Instructions accurate
- [ ] Migration tracked

---

## Common Issues & Solutions

### Issue: Tiles Definition Not Found
**Symptom**: 404 error or "Could not resolve view" exception  
**Solution**: 
1. Check tiles.xml definition name matches controller return value
2. Verify TilesConfigurer bean has correct definitions path
3. Ensure TilesViewResolver has higher order (1) than JSP resolver

### Issue: JSTL Tags Not Resolved
**Symptom**: Tags render as plain text in browser  
**Solution**:
1. Verify JSTL dependency in pom.xml
2. Check taglib directive: `<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>`
3. Ensure web.xml uses Servlet 3.0+ schema

### Issue: DispatcherServlet Not Loading
**Symptom**: 404 on all URLs or servlet not found error  
**Solution**:
1. Check web.xml servlet-mapping url-pattern is "/"
2. Verify contextConfigLocation points to correct package
3. Ensure @Configuration class has @ComponentScan

### Issue: Test Coverage Below 80%
**Symptom**: JaCoCo check fails during build  
**Solution**:
1. Add tests for uncovered methods
2. Test both "/" and "/index" paths
3. Add negative test cases
4. Test edge cases and error scenarios

### Issue: Compilation Errors After Migration
**Symptom**: Maven compile fails with import errors  
**Solution**:
1. Verify no Struts imports remain
2. Check Spring dependencies are correct versions
3. Ensure Java 21 compatibility
4. Run 'mvn clean' to remove stale artifacts

---

## Success Metrics

### Completion Criteria
- [ ] All 32 tasks marked complete
- [ ] 'mvn clean verify' passes
- [ ] Test coverage ≥80%
- [ ] Manual testing checklist complete
- [ ] No Struts dependencies remain
- [ ] No console errors in browser
- [ ] Documentation complete

### Performance Metrics
- [ ] Page load time <2 seconds
- [ ] Build time <5 minutes
- [ ] Test execution time <1 minute

### Quality Metrics
- [ ] Zero compilation errors
- [ ] Zero test failures
- [ ] Code coverage ≥80%
- [ ] Lighthouse accessibility score ≥90
- [ ] WCAG AA compliance verified

---

## Next Steps

After completing all tasks:

1. **Code Review**: Use code-review-checklist.md
2. **User Acceptance Testing**: Validate against specification acceptance criteria
3. **Performance Testing**: Measure page load times under load
4. **Security Review**: Check for vulnerabilities
5. **Migration of Next Feature**: User List or User Form functionality

---

**Document Version**: 1.0  
**Last Updated**: December 3, 2025  
**Status**: Ready for implementation
