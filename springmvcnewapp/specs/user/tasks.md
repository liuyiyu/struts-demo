# Tasks: User Management Module - Spring MVC Migration

**Input**: Design documents from `/specs/user/`
**Prerequisites**: plan.md (completed), specs.md (completed), constitution.md (available)

**Tests**: Test tasks are included per implementation plan requirements to achieve 80% code coverage target.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

---

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

---

## Path Conventions

All paths are relative to `springmvcnewapp/` workspace:
- Backend: `src/main/java/com/example/newapp/`
- Resources: `src/main/resources/`
- Views: `src/main/webapp/WEB-INF/jsp/`
- Tests: `src/test/java/com/example/newapp/`
- Configuration: `pom.xml`, `src/main/webapp/WEB-INF/web.xml`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and Maven configuration for Spring MVC migration

- [ ] T001 Update pom.xml to remove all Struts 2 dependencies (struts2-core, struts2-convention-plugin, struts2-tiles-plugin)
- [ ] T002 Update pom.xml to add Spring MVC dependencies (spring-webmvc 6.x, spring-context, spring-jdbc)
- [ ] T003 [P] Update pom.xml to add Spring Tiles integration dependencies (tiles-core 3.x, tiles-jsp, tiles-extras)
- [ ] T004 [P] Update pom.xml to add validation dependencies (hibernate-validator 8.x, jakarta.validation-api 3.x)
- [ ] T005 [P] Update pom.xml to add Jakarta servlet API 5.x (replacing javax.servlet)
- [ ] T006 [P] Update pom.xml to add testing dependencies (spring-test, junit-jupiter 5.x, mockito-core 5.x)
- [ ] T007 [P] Update pom.xml to configure Maven compiler plugin for Java 21
- [ ] T008 [P] Update pom.xml to add JaCoCo plugin for code coverage reporting
- [ ] T009 Verify Maven build succeeds with `mvn clean compile` after dependency updates

**Checkpoint**: Maven dependencies updated - Spring MVC framework ready

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core Spring configuration that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [ ] T010 Create WebMvcConfig.java in src/main/java/com/example/newapp/config/ with @EnableWebMvc and component scanning
- [ ] T011 Create TilesConfig.java in src/main/java/com/example/newapp/config/ with TilesConfigurer bean
- [ ] T012 Create DataSourceConfig.java in src/main/java/com/example/newapp/config/ with H2 DataSource and JdbcTemplate beans
- [ ] T013 Add @EnableTransactionManagement to DataSourceConfig.java
- [ ] T014 Create application.properties in src/main/resources/ with H2 database configuration (jdbc:h2:mem:testdb)
- [ ] T015 Create schema.sql in src/main/resources/ with CREATE TABLE users statement
- [ ] T016 Create data.sql in src/main/resources/ with sample user INSERT statements (John Doe, Jane Smith, Mike Johnson)
- [ ] T017 Update web.xml in src/main/webapp/WEB-INF/ to replace Struts filter with Spring DispatcherServlet
- [ ] T018 Copy tiles.xml from reference project to src/main/webapp/WEB-INF/ and verify definition paths
- [ ] T019 Verify Spring context loads with `mvn clean compile` and check for configuration errors

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - View Application Home Page (Priority: P1) 🎯 MVP

**Goal**: Display home page with welcome content, navigation, and consistent Tiles layout (header, menu, footer)

**Independent Test**: Access http://localhost:8080/ and verify home page renders with layout components and navigation links

### Implementation for User Story 1

- [ ] T020 [P] [US1] Create base-layout.jsp in src/main/webapp/WEB-INF/jsp/layout/ with Tiles structure (header, menu, body, footer)
- [ ] T021 [P] [US1] Create header.jsp in src/main/webapp/WEB-INF/jsp/layout/ with application title (convert from Struts tags to JSTL)
- [ ] T022 [P] [US1] Create menu.jsp in src/main/webapp/WEB-INF/jsp/layout/ with navigation links (Home, User List, Add User) using <c:url>
- [ ] T023 [P] [US1] Create footer.jsp in src/main/webapp/WEB-INF/jsp/layout/ with copyright and framework attribution
- [ ] T024 [P] [US1] Create home.jsp in src/main/webapp/WEB-INF/jsp/pages/ with welcome content (convert from Struts tags to JSTL/EL)
- [ ] T025 [US1] Create HomeController.java in src/main/java/com/example/newapp/controller/ with @GetMapping("/") returning "home" view
- [ ] T026 [US1] Update tiles.xml to define "home" Tiles definition with base-layout template and home.jsp body
- [ ] T027 [US1] Update tiles.xml to define "baseLayout" definition with header, menu, footer, and body attributes

### Tests for User Story 1

- [ ] T028 [P] [US1] Create HomeControllerTest.java in src/test/java/com/example/newapp/controller/ to test home page mapping
- [ ] T029 [P] [US1] Verify HomeControllerTest returns correct view name "home"
- [ ] T030 [US1] Run `mvn clean test -Dtest=HomeControllerTest` to verify tests pass
- [ ] T031 [US1] Run `mvn clean package` and deploy to Tomcat to verify home page renders correctly

**Checkpoint**: User Story 1 complete - home page displays with consistent layout and navigation

---

## Phase 4: User Story 2 - View List of All Users (Priority: P1)

**Goal**: Display table of all users with columns (ID, First Name, Last Name, Email, Phone) and action buttons (Edit, Delete)

**Independent Test**: Navigate to http://localhost:8080/users/list and verify all users display in table with action buttons

### Implementation for User Story 2

- [ ] T032 [P] [US2] Create User.java model in src/main/java/com/example/newapp/model/ with fields (id, firstName, lastName, email, phone)
- [ ] T033 [P] [US2] Add JSR-303 validation annotations to User.java (@NotBlank, @Email, @Size)
- [ ] T034 [P] [US2] Add constructors, getters, setters, and toString() to User.java
- [ ] T035 [P] [US2] Create UserDao.java interface in src/main/java/com/example/newapp/dao/ with findAll(), findById(), insert(), update(), delete() methods
- [ ] T036 [US2] Create UserDaoImpl.java in src/main/java/com/example/newapp/dao/ implementing UserDao with JdbcTemplate
- [ ] T037 [US2] Add @Repository annotation to UserDaoImpl.java
- [ ] T038 [US2] Implement UserRowMapper inner class in UserDaoImpl.java to map ResultSet to User
- [ ] T039 [P] [US2] Create UserService.java interface in src/main/java/com/example/newapp/service/ with getAllUsers(), getUserById(), save(), deleteUser() methods
- [ ] T040 [US2] Create UserServiceImpl.java in src/main/java/com/example/newapp/service/ implementing UserService
- [ ] T041 [US2] Add @Service and @Transactional annotations to UserServiceImpl.java
- [ ] T042 [US2] Inject UserDao via constructor in UserServiceImpl.java
- [ ] T043 [US2] Create UserController.java in src/main/java/com/example/newapp/controller/ with @RequestMapping("/users")
- [ ] T044 [US2] Implement list() method in UserController.java with @GetMapping("/list") returning "userList" view
- [ ] T045 [US2] Inject UserService via constructor in UserController.java
- [ ] T046 [US2] Add model.addAttribute("users", userService.getAllUsers()) to list() method
- [ ] T047 [US2] Create user-list.jsp in src/main/webapp/WEB-INF/jsp/pages/ with table displaying users
- [ ] T048 [US2] Replace <s:iterator> with <c:forEach> in user-list.jsp to loop through users
- [ ] T049 [US2] Replace <s:property> with ${user.firstName} EL expressions in user-list.jsp
- [ ] T050 [US2] Add Edit button with <a href="<c:url value='/users/edit/${user.id}'/>" in user-list.jsp
- [ ] T051 [US2] Add Delete button with <a href="<c:url value='/users/delete/${user.id}'/>" and onclick confirmation in user-list.jsp
- [ ] T052 [US2] Add "Add New User" button linking to /users/form in user-list.jsp
- [ ] T053 [US2] Add empty state message with <c:if test="${empty users}"> in user-list.jsp
- [ ] T054 [US2] Add flash message display for ${message} and ${error} attributes in user-list.jsp
- [ ] T055 [US2] Update tiles.xml to define "userList" Tiles definition with base-layout and user-list.jsp body

### Tests for User Story 2

- [ ] T056 [P] [US2] Create UserTest.java in src/test/java/com/example/newapp/model/ to test User model validation
- [ ] T057 [P] [US2] Create UserDaoTest.java in src/test/java/com/example/newapp/dao/ to test all DAO CRUD operations
- [ ] T058 [P] [US2] Create UserServiceTest.java in src/test/java/com/example/newapp/service/ to test service layer with mocked DAO
- [ ] T059 [P] [US2] Create UserControllerTest.java in src/test/java/com/example/newapp/controller/ to test list() method with MockMvc
- [ ] T060 [US2] Run `mvn clean test -Dtest=*Test` to verify all tests pass
- [ ] T061 [US2] Run `mvn clean package` and deploy to Tomcat to verify user list displays correctly

**Checkpoint**: User Story 2 complete - user list displays all users with action buttons

---

## Phase 5: User Story 3 - Create a New User (Priority: P1)

**Goal**: Display empty form for creating new user with validation and save functionality

**Independent Test**: Click "Add New User" button, fill form with valid data, submit, and verify user appears in list

### Implementation for User Story 3

- [ ] T062 [US3] Implement showForm() method in UserController.java with @GetMapping("/form") returning "userForm" view
- [ ] T063 [US3] Add model.addAttribute("user", new User()) to showForm() method
- [ ] T064 [US3] Implement save() method in UserController.java with @PostMapping("/save") accepting @Valid User and BindingResult
- [ ] T065 [US3] Add validation error handling in save() method (if result.hasErrors() return "userForm")
- [ ] T066 [US3] Call userService.save(user) in save() method for successful validation
- [ ] T067 [US3] Add redirectAttributes.addFlashAttribute("message", "User created successfully!") in save() method
- [ ] T068 [US3] Return "redirect:/users/list" from save() method (Post-Redirect-Get pattern)
- [ ] T069 [US3] Add exception handling in save() method with try-catch and error message
- [ ] T070 [US3] Create user-form.jsp in src/main/webapp/WEB-INF/jsp/pages/ with Spring Form tags
- [ ] T071 [US3] Add <form:form action="/users/save" modelAttribute="user" method="post"> to user-form.jsp
- [ ] T072 [US3] Replace <s:hidden name="user.id"> with <form:hidden path="id"/> in user-form.jsp
- [ ] T073 [US3] Replace <s:textfield name="user.firstName"> with <form:input path="firstName"/> in user-form.jsp
- [ ] T074 [US3] Add <form:errors path="firstName" cssClass="error"/> below each form field in user-form.jsp
- [ ] T075 [US3] Add all form fields (firstName, lastName, email, phone) with Spring Form tags in user-form.jsp
- [ ] T076 [US3] Add "Save" submit button and "Cancel" link to /users/list in user-form.jsp
- [ ] T077 [US3] Add conditional title display "Add New User" vs "Edit User" using <c:if test="${user.id != null}"> in user-form.jsp
- [ ] T078 [US3] Add required field indicators (*) and labels to form fields in user-form.jsp
- [ ] T079 [US3] Update tiles.xml to define "userForm" Tiles definition with base-layout and user-form.jsp body
- [ ] T080 [US3] Update menu.jsp to highlight active menu item based on current page

### Tests for User Story 3

- [ ] T081 [P] [US3] Add test for showForm() method in UserControllerTest.java to verify empty User object in model
- [ ] T082 [P] [US3] Add test for save() method with valid data in UserControllerTest.java
- [ ] T083 [P] [US3] Add test for save() method with validation errors in UserControllerTest.java
- [ ] T084 [P] [US3] Add test for save() method with exception handling in UserControllerTest.java
- [ ] T085 [US3] Run `mvn clean test -Dtest=UserControllerTest` to verify all controller tests pass
- [ ] T086 [US3] Run `mvn clean package` and deploy to Tomcat to verify user creation works

**Checkpoint**: User Story 3 complete - new users can be created with validation

---

## Phase 6: User Story 4 - Edit an Existing User (Priority: P2)

**Goal**: Display form pre-filled with existing user data and save changes

**Independent Test**: Click "Edit" button on user in list, modify fields, save, and verify changes appear in list

### Implementation for User Story 4

- [ ] T087 [US4] Implement edit() method in UserController.java with @GetMapping("/edit/{id}") and @PathVariable Long id
- [ ] T088 [US4] Call userService.getUserById(id) in edit() method
- [ ] T089 [US4] Add null check for user in edit() method - if null, add error and redirect to list
- [ ] T090 [US4] Add model.addAttribute("user", user) to edit() method
- [ ] T091 [US4] Return "userForm" view from edit() method (reuses same form as create)
- [ ] T092 [US4] Update save() method in UserController.java to detect create vs update based on user.getId()
- [ ] T093 [US4] Add conditional success message "User created successfully!" vs "User updated successfully!" in save() method
- [ ] T094 [US4] Verify user-form.jsp automatically pre-fills fields via Spring Form tags modelAttribute binding
- [ ] T095 [US4] Verify user-form.jsp displays "Edit User" title when user.id is not null

### Tests for User Story 4

- [ ] T096 [P] [US4] Add test for edit() method with valid user ID in UserControllerTest.java
- [ ] T097 [P] [US4] Add test for edit() method with non-existent user ID in UserControllerTest.java
- [ ] T098 [P] [US4] Add test for save() method in update mode in UserControllerTest.java
- [ ] T099 [US4] Run `mvn clean test -Dtest=UserControllerTest` to verify all tests pass
- [ ] T100 [US4] Run `mvn clean package` and deploy to Tomcat to verify user editing works

**Checkpoint**: User Story 4 complete - existing users can be edited and updated

---

## Phase 7: User Story 5 - Delete a User (Priority: P2)

**Goal**: Delete user with confirmation dialog and display success message

**Independent Test**: Click "Delete" button on user in list, confirm deletion, and verify user no longer appears

### Implementation for User Story 5

- [ ] T101 [US5] Implement delete() method in UserController.java with @GetMapping("/delete/{id}") and @PathVariable Long id
- [ ] T102 [US5] Call userService.deleteUser(id) in delete() method within try-catch block
- [ ] T103 [US5] Add redirectAttributes.addFlashAttribute("message", "User deleted successfully!") for successful deletion
- [ ] T104 [US5] Add exception handling in delete() method with error message for non-existent user
- [ ] T105 [US5] Return "redirect:/users/list" from delete() method
- [ ] T106 [US5] Verify user-list.jsp has onclick="return confirm('Are you sure?')" on delete links
- [ ] T107 [US5] Test deletion with non-existent user ID to ensure error handling works

### Tests for User Story 5

- [ ] T108 [P] [US5] Add test for delete() method with valid user ID in UserControllerTest.java
- [ ] T109 [P] [US5] Add test for delete() method with non-existent user ID in UserControllerTest.java
- [ ] T110 [P] [US5] Add test for delete() method with exception handling in UserControllerTest.java
- [ ] T111 [US5] Run `mvn clean test -Dtest=UserControllerTest` to verify all tests pass
- [ ] T112 [US5] Run `mvn clean package` and deploy to Tomcat to verify user deletion works

**Checkpoint**: User Story 5 complete - users can be deleted with confirmation

---

## Phase 8: User Story 6 - Navigate Through Application (Priority: P3)

**Goal**: Consistent navigation menu with active state highlighting and functional links

**Independent Test**: Click each menu item and verify navigation works and active menu item is highlighted

### Implementation for User Story 6

- [ ] T113 [US6] Add active menu item highlighting logic to menu.jsp using current request URI
- [ ] T114 [US6] Add CSS class "active" to current menu item in menu.jsp based on ${pageContext.request.requestURI}
- [ ] T115 [US6] Verify all menu links navigate correctly (Home → /, User List → /users/list, Add User → /users/form)
- [ ] T116 [US6] Test navigation flow: Home → User List → Add User → Save → User List → Edit User → Save → User List
- [ ] T117 [US6] Verify header displays consistently across all pages
- [ ] T118 [US6] Verify footer displays consistently across all pages

### Tests for User Story 6

- [ ] T119 [P] [US6] Create integration test UserIntegrationTest.java in src/test/java/com/example/newapp/integration/
- [ ] T120 [US6] Add test for complete user creation flow in UserIntegrationTest.java
- [ ] T121 [US6] Add test for complete user edit flow in UserIntegrationTest.java
- [ ] T122 [US6] Add test for complete user delete flow in UserIntegrationTest.java
- [ ] T123 [US6] Add test for navigation between all pages in UserIntegrationTest.java
- [ ] T124 [US6] Run `mvn clean test -Dtest=UserIntegrationTest` to verify integration tests pass

**Checkpoint**: User Story 6 complete - all navigation works correctly with consistent layout

---

## Phase 9: Polish & Cross-Cutting Concerns

**Purpose**: Final improvements, code quality, and verification

- [ ] T125 [P] Run `mvn clean test` to verify all unit and integration tests pass
- [ ] T126 [P] Run `mvn jacoco:report` to generate code coverage report
- [ ] T127 Verify code coverage is ≥ 80% in target/site/jacoco/index.html
- [ ] T128 [P] Review and add missing unit tests to reach 80% coverage threshold
- [ ] T129 [P] Add JavaDoc comments to public methods in controllers, services, and DAOs
- [ ] T130 [P] Remove unused imports and clean up code formatting
- [ ] T131 Verify zero Struts dependencies remain in pom.xml (mvn dependency:tree | grep struts)
- [ ] T132 Run `mvn clean compile` to verify successful compilation
- [ ] T133 Run `mvn clean package` to verify WAR file builds successfully
- [ ] T134 Deploy WAR to Tomcat and perform manual smoke test of all features
- [ ] T135 [P] Create MIGRATION_SUMMARY.md documenting all changes, files created, and migration notes
- [ ] T136 [P] Update docs/quickstart.md with setup and testing instructions
- [ ] T137 Perform side-by-side comparison with reference Struts application to verify feature parity
- [ ] T138 Document any deviations from reference application behavior
- [ ] T139 Create implementation summary in IMPLEMENTATION_SUMMARY.md with task completion status
- [ ] T140 Final verification: All 6 user stories work independently and integration is seamless

**Checkpoint**: Migration complete - Spring MVC application is fully functional with 80% test coverage

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3-8)**: All depend on Foundational phase completion
  - User Story 1 (P1): Can start after Phase 2 - No dependencies on other stories
  - User Story 2 (P1): Can start after Phase 2 - No dependencies on other stories
  - User Story 3 (P1): **Depends on User Story 2 (User model, UserService, UserController exist)**
  - User Story 4 (P2): **Depends on User Story 3 (UserController.save() method exists)**
  - User Story 5 (P2): **Depends on User Story 2 (UserController and UserService exist)**
  - User Story 6 (P3): Can start after Phase 2 but best after all other stories for testing navigation
- **Polish (Phase 9)**: Depends on all user stories being complete

### User Story Dependencies

**Independent Stories** (can be worked in parallel after Phase 2):
- User Story 1: Home page and layout (foundational for UI)
- User Story 2: User list (foundational for CRUD)

**Dependent Stories** (must wait for prerequisites):
- User Story 3: Depends on User Story 2 (needs User model, UserService, UserController base)
- User Story 4: Depends on User Story 3 (needs UserController.save() method)
- User Story 5: Depends on User Story 2 (needs UserController and UserService)
- User Story 6: Best done after all other stories to test complete navigation

### Recommended Execution Order

**Sequential (Single Developer)**:
1. Phase 1: Setup (T001-T009)
2. Phase 2: Foundational (T010-T019) ⚠️ MUST COMPLETE BEFORE STORIES
3. Phase 3: User Story 1 (T020-T031) - MVP Foundation
4. Phase 4: User Story 2 (T032-T061) - Core CRUD
5. Phase 5: User Story 3 (T062-T086) - Create functionality
6. Phase 6: User Story 4 (T087-T100) - Edit functionality
7. Phase 7: User Story 5 (T101-T112) - Delete functionality
8. Phase 8: User Story 6 (T113-T124) - Navigation polish
9. Phase 9: Polish (T125-T140) - Quality and verification

**Parallel (Multiple Developers)**:
1. Phase 1: Setup - Team works together (T001-T009)
2. Phase 2: Foundational - Team works together (T010-T019)
3. After Phase 2 completion, split work:
   - **Developer A**: Phase 3 - User Story 1 (T020-T031)
   - **Developer B**: Phase 4 - User Story 2 (T032-T061)
4. After Phase 4 completion:
   - **Developer A**: Phase 5 - User Story 3 (T062-T086) [depends on US2]
   - **Developer B**: Phase 7 - User Story 5 (T101-T112) [depends on US2]
5. After Phase 5 completion:
   - **Developer A**: Phase 6 - User Story 4 (T087-T100) [depends on US3]
   - **Developer B**: Phase 8 - User Story 6 (T113-T124)
6. Phase 9: Polish - Team works together (T125-T140)

### Within Each User Story

**General Pattern**:
1. Models before services
2. DAOs/repositories before services
3. Services before controllers
4. Controllers before views
5. Views before tests
6. All implementation before integration tests

**Test Pattern**:
1. Unit tests can be written in parallel with implementation (TDD approach)
2. Integration tests should be written after story implementation is complete
3. Tests marked [P] can run in parallel

### Parallel Opportunities

**Phase 1 - Setup (All Parallel)**:
- T002-T008 can all run in parallel after T001

**Phase 2 - Foundational (Some Parallel)**:
- T010, T011, T012 can run in parallel (different config files)
- T015, T016 can run in parallel (different SQL files)

**Phase 3 - User Story 1 (Many Parallel)**:
- T020-T024 can all run in parallel (different JSP files)
- T028-T029 can run in parallel (different test methods)

**Phase 4 - User Story 2 (Many Parallel)**:
- T032-T034 can run in parallel (same file, different methods)
- T035, T039 can run in parallel (different interface files)
- T056-T059 can all run in parallel (different test files)

**Phase 5 - User Story 3 (Some Parallel)**:
- T081-T084 can run in parallel (different test methods)

**Phase 9 - Polish (Many Parallel)**:
- T125, T126, T128, T129, T130, T135, T136 can all run in parallel

---

## Parallel Example: User Story 2

```bash
# Step 1: Launch all model and interface tasks in parallel
Task T032: "Create User.java model"
Task T033: "Add validation annotations to User.java"
Task T034: "Add getters/setters to User.java"
Task T035: "Create UserDao interface"
Task T039: "Create UserService interface"

# Step 2: After interfaces complete, implement classes
Task T036: "Create UserDaoImpl.java"
Task T040: "Create UserServiceImpl.java"

# Step 3: After services complete, create controller and view
Task T043-T046: "Create UserController and list() method"
Task T047-T055: "Create user-list.jsp"

# Step 4: Launch all tests in parallel
Task T056: "Create UserTest.java"
Task T057: "Create UserDaoTest.java"
Task T058: "Create UserServiceTest.java"
Task T059: "Create UserControllerTest.java"
```

---

## Implementation Strategy

### MVP First (User Stories 1-3 Only)

**Minimum Viable Product**: Complete only Priority 1 (P1) stories first

1. Complete Phase 1: Setup (T001-T009)
2. Complete Phase 2: Foundational (T010-T019) ⚠️ CRITICAL BLOCKER
3. Complete Phase 3: User Story 1 - Home Page (T020-T031)
4. Complete Phase 4: User Story 2 - User List (T032-T061)
5. Complete Phase 5: User Story 3 - Create User (T062-T086)
6. **STOP and VALIDATE**: Test all P1 stories independently
7. Run Phase 9 verification tasks (T125-T140)
8. Deploy/Demo MVP

**MVP Delivers**:
- ✅ Home page with navigation
- ✅ View all users in list
- ✅ Create new users
- ✅ Basic CRUD foundation
- ✅ Consistent Tiles layout

### Incremental Delivery

**Full Feature Set**: Complete all user stories in priority order

1. Complete MVP (Phases 1-5)
2. Add Phase 6: User Story 4 - Edit User (T087-T100) → Test independently → Deploy
3. Add Phase 7: User Story 5 - Delete User (T101-T112) → Test independently → Deploy
4. Add Phase 8: User Story 6 - Navigation (T113-T124) → Test independently → Deploy
5. Complete Phase 9: Polish & Verification (T125-T140)
6. Final deployment with all features

**Benefit**: Each phase adds value without breaking previous functionality

### Parallel Team Strategy

**With 2 Developers**:

1. **Together**: Complete Phase 1 + Phase 2 (T001-T019)
2. **Split after Phase 2**:
   - Developer A: User Story 1 (T020-T031)
   - Developer B: User Story 2 (T032-T061)
3. **After Story 2 completes**:
   - Developer A: User Story 3 (T062-T086) [depends on US2]
   - Developer B: User Story 5 (T101-T112) [depends on US2]
4. **After Story 3 completes**:
   - Developer A: User Story 4 (T087-T100) [depends on US3]
   - Developer B: User Story 6 (T113-T124)
5. **Together**: Phase 9 Polish (T125-T140)

**Benefit**: Maximizes parallelism while respecting dependencies

---

## Verification Checklist

### After Each Phase

- [ ] Run `mvn clean compile` - must succeed
- [ ] Run `mvn clean test` - all tests must pass
- [ ] Review git diff to verify changes are correct
- [ ] Commit changes with descriptive message

### After User Story Completion

- [ ] Manual test of user story acceptance scenarios
- [ ] Verify user story works independently
- [ ] Verify integration with previous stories
- [ ] Check for console errors or warnings
- [ ] Verify test coverage for story components

### Final Verification (Phase 9)

- [ ] All 140 tasks marked complete
- [ ] All 6 user stories fully functional
- [ ] Test coverage ≥ 80% (JaCoCo report)
- [ ] Zero Struts dependencies (mvn dependency:tree)
- [ ] WAR builds successfully (mvn clean package)
- [ ] Application deploys to Tomcat without errors
- [ ] All manual test scenarios pass
- [ ] Feature parity with reference Struts application confirmed
- [ ] Documentation complete (MIGRATION_SUMMARY.md, IMPLEMENTATION_SUMMARY.md)

---

## Notes

- **[P] tasks**: Different files or independent operations - can run in parallel
- **[Story] label**: Maps task to specific user story for traceability and progress tracking
- **User Story independence**: Each story should be testable independently after completion
- **Test-driven option**: Tests can be written before implementation (TDD) for all [P] test tasks
- **Commit frequency**: Commit after each task or logical group of tasks
- **Checkpoints**: Stop at each checkpoint to validate story functionality
- **Avoid**: Working on same file simultaneously, cross-story dependencies that break independence

---

## Task Summary

- **Total Tasks**: 140
- **Phase 1 (Setup)**: 9 tasks
- **Phase 2 (Foundational)**: 10 tasks (BLOCKING)
- **Phase 3 (User Story 1)**: 12 tasks (includes 4 test tasks)
- **Phase 4 (User Story 2)**: 30 tasks (includes 6 test tasks)
- **Phase 5 (User Story 3)**: 25 tasks (includes 6 test tasks)
- **Phase 6 (User Story 4)**: 14 tasks (includes 5 test tasks)
- **Phase 7 (User Story 5)**: 12 tasks (includes 5 test tasks)
- **Phase 8 (User Story 6)**: 12 tasks (includes 6 test tasks)
- **Phase 9 (Polish)**: 16 tasks

**Parallel Opportunities**: 45+ tasks marked [P] can run in parallel within their phase

**MVP Scope (P1 Stories Only)**: Tasks T001-T086 (86 tasks)

**Test Tasks**: 38 test tasks (27% of total) to achieve 80% coverage goal

---

**Status**: ✅ Ready for Implementation  
**Next Step**: Begin with Phase 1 (T001-T009) - Maven dependency updates  
**Command**: `/speckit.implement` to start code generation

---

*Document Version: 1.0*  
*Last Updated: December 3, 2025*
