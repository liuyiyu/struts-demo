# Tasks: Struts to Spring MVC Migration

**Input**: Design documents from `C:\dev\struts-demo-sdd\sturts-demo-springmvc-b4\springmvcnewapp\specs\main\`  
**Prerequisites**: plan.md, specs.md, research.md, data-model.md, contracts/controller-api.md

**Feature**: Migrate Apache Struts 2 user management application to Spring MVC framework with Jakarta namespace and Java 21

**Tests**: No tests requested in specification - focusing on code migration and compilation verification

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions

All paths are relative to: `C:\dev\struts-demo-sdd\sturts-demo-springmvc-b4\springmvcnewapp\`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [X] T001 Create Maven project structure with standard directories: src/main/java, src/main/resources, src/main/webapp, src/test/java
- [X] T002 Configure pom.xml with Spring MVC dependencies (spring-webmvc, spring-context, spring-jdbc, spring-test)
- [X] T003 [P] Add Jakarta dependencies to pom.xml: jakarta.servlet-api 6.0.0, jsp-api, jstl
- [X] T004 [P] Add H2 database dependency to pom.xml (in-memory mode)
- [X] T005 [P] Add Jakarta validation dependencies to pom.xml: jakarta.validation-api, hibernate-validator
- [X] T006 [P] Add test dependencies to pom.xml: junit-jupiter 5.10.x, mockito-core
- [X] T007 [P] Configure Maven compiler plugin for Java 21 in pom.xml
- [X] T008 Remove all Struts dependencies from pom.xml (struts2-core, struts2-convention-plugin, struts2-config-browser-plugin, struts2-tiles-plugin)
- [X] T009 Create package structure: com.example.newapp.{config, controller, model, service}
- [X] T010 Verify build: Run `mvn clean compile` to ensure project compiles successfully

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T011 Create User model in src/main/java/com/example/newapp/model/User.java with Jakarta validation annotations
- [X] T012 Create database schema.sql in src/main/resources/schema.sql with users table definition
- [X] T013 Create database data.sql in src/main/resources/data.sql with 3 sample users (John Doe, Jane Smith, Mike Johnson)
- [X] T014 Create DataSourceConfig.java in src/main/java/com/example/newapp/config/ with H2 DataSource and JdbcTemplate beans
- [X] T015 Create WebMvcConfig.java in src/main/java/com/example/newapp/config/ extending WebMvcConfigurer with InternalResourceViewResolver
- [X] T016 Configure web.xml in src/main/webapp/WEB-INF/web.xml with DispatcherServlet mapping
- [X] T017 Create application.properties in src/main/resources/ with H2 database configuration
- [X] T018 Create UserService interface in src/main/java/com/example/newapp/service/UserService.java
- [X] T019 Create UserServiceImpl in src/main/java/com/example/newapp/service/UserServiceImpl.java with @Service annotation and JdbcTemplate
- [X] T020 Implement UserService methods: findAll(), findById(), save(), update(), deleteById(), emailExists()
- [X] T021 Create common JSP includes directory: src/main/webapp/WEB-INF/jsp/common/
- [X] T022 [P] Create header.jsp in src/main/webapp/WEB-INF/jsp/common/ with page title parameter support
- [X] T023 [P] Create menu.jsp in src/main/webapp/WEB-INF/jsp/common/ with navigation links (Home, User List, Add User)
- [X] T024 [P] Create footer.jsp in src/main/webapp/WEB-INF/jsp/common/ with copyright and framework info
- [X] T025 Verify foundational build: Run `mvn clean compile` to ensure all core components compile

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Home Page Display (Priority: P1) 🎯 MVP

**Goal**: Display application home page with title, description, feature list, quick links, and navigation menu

**Independent Test**: Navigate to `/` or `/home` - home page renders with all content and navigation works

### Implementation for User Story 1

- [X] T026 [US1] Create HomeController in src/main/java/com/example/newapp/controller/HomeController.java with @Controller annotation
- [X] T027 [US1] Implement home() method in HomeController with @GetMapping({"/", "/home"}) returning "home" view
- [X] T028 [US1] Create home.jsp in src/main/webapp/WEB-INF/jsp/home.jsp with includes for header, menu, footer
- [X] T029 [US1] Add home page content to home.jsp: application title "Spring MVC Demo Application", description, feature list
- [X] T030 [US1] Add quick links to home.jsp: "View Users" (→ /user-list), "Add New User" (→ /user-form)
- [X] T031 [US1] Add database information section to home.jsp displaying "H2 In-Memory Database"
- [X] T032 [US1] Verify User Story 1: Run `mvn clean compile`, start application, access `/` and `/home` URLs

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently

---

## Phase 4: User Story 2 - User List View (Priority: P2)

**Goal**: Display all users in a table format with columns for ID, First Name, Last Name, Email, Phone, and action buttons

**Independent Test**: Navigate to `/user-list` - table displays all users sorted by ID with Edit/Delete buttons and "Add New User" button

### Implementation for User Story 2

- [X] T033 [US2] Create UserController in src/main/java/com/example/newapp/controller/UserController.java with @Controller and @RequestMapping("/user")
- [X] T034 [US2] Inject UserService into UserController using @Autowired annotation
- [X] T035 [US2] Implement listUsers() method in UserController with @GetMapping("/user-list"), load all users from service, add to model
- [X] T036 [US2] Create user-list.jsp in src/main/webapp/WEB-INF/jsp/user-list.jsp with includes for header, menu, footer
- [X] T037 [US2] Add "Add New User" button to user-list.jsp linking to /user-form
- [X] T038 [US2] Add users table to user-list.jsp using JSTL <c:forEach> with columns: ID, First Name, Last Name, Email, Phone, Actions
- [X] T039 [US2] Add Edit button to each row in user-list.jsp linking to /user-form?id=${user.id}
- [X] T040 [US2] Add Delete button to each row in user-list.jsp with JavaScript confirmation linking to /user/delete?id=${user.id}
- [X] T041 [US2] Add empty state message to user-list.jsp: "No users found. Add your first user!" (displayed when users list is empty)
- [X] T042 [US2] Add success/error message display to user-list.jsp using JSTL <c:if> for flash attributes
- [X] T043 [US2] Verify User Story 2: Run `mvn clean compile`, access `/user-list`, verify 3 sample users display correctly

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently

---

## Phase 5: User Story 3 - Create New User (Priority: P3)

**Goal**: Provide form to create new user with validation for required fields, email format, and email uniqueness

**Independent Test**: Navigate to `/user-form`, submit form with all required fields - new user created and appears in user list

### Implementation for User Story 3

- [X] T044 [US3] Implement showForm() method in UserController with @GetMapping("/user-form"), create empty User object, add to model with formTitle "Add New User"
- [X] T045 [US3] Create user-form.jsp in src/main/webapp/WEB-INF/jsp/user-form.jsp with includes for header, menu, footer
- [X] T046 [US3] Add Spring form to user-form.jsp using <form:form> with modelAttribute="user" and action="/user/save"
- [X] T047 [US3] Add form fields to user-form.jsp: firstName (required*), lastName (required*), email (required*), phone (optional) using <form:input>
- [X] T048 [US3] Add field error display to user-form.jsp using <form:errors> for each field
- [X] T049 [US3] Add hidden field for user ID to user-form.jsp using <form:hidden path="id"/>
- [X] T050 [US3] Add Submit button to user-form.jsp labeled "Save User" and Cancel button linking to /user-list
- [X] T051 [US3] Implement saveUser() method in UserController with @PostMapping("/save"), @Valid User parameter, BindingResult, RedirectAttributes
- [X] T052 [US3] Add validation error handling to saveUser(): if BindingResult has errors, return "user-form" view with preserved data
- [X] T053 [US3] Add email uniqueness check to saveUser(): catch service exception, add field error to BindingResult, return "user-form"
- [X] T054 [US3] Add success flow to saveUser(): redirect to /user-list with flash attribute "User saved successfully"
- [X] T055 [US3] Verify User Story 3: Submit form with valid data, verify user created; submit with missing fields, verify validation errors

**Checkpoint**: User creation functionality complete and independently testable

---

## Phase 6: User Story 4 - Edit Existing User (Priority: P4)

**Goal**: Allow editing of existing user data with same validation rules as create, preserving data on validation failure

**Independent Test**: Click Edit on user list, modify data, save - changes persist in database and user list

### Implementation for User Story 4

- [X] T056 [US4] Implement editUser() method in UserController with @GetMapping("/user-form"), @RequestParam Long id, load user from service by id
- [X] T057 [US4] Add error handling to editUser(): if user not found, redirect to /user-list with error flash message "User not found"
- [X] T058 [US4] Add user to model in editUser() with formTitle "Edit User"
- [X] T059 [US4] Update saveUser() to distinguish create vs update: if user.getId() == null → create, else → update
- [X] T060 [US4] Update success message in saveUser() to show "User updated successfully" for updates
- [X] T061 [US4] Ensure email uniqueness check in service excludes current user ID during update
- [X] T062 [US4] Verify User Story 4: Edit user, change first name, save - verify update persists; change email to duplicate - verify validation error

**Checkpoint**: All CRUD operations except delete are now functional

---

## Phase 7: User Story 5 - Delete User (Priority: P5)

**Goal**: Enable deletion of users with JavaScript confirmation dialog to prevent accidental deletions

**Independent Test**: Click Delete on user list, confirm dialog - user removed from database and no longer appears in list

### Implementation for User Story 5

- [X] T063 [US5] Implement deleteUser() method in UserController with @GetMapping("/delete"), @RequestParam Long id, RedirectAttributes
- [X] T064 [US5] Call userService.deleteById() in deleteUser() method
- [X] T065 [US5] Add error handling to deleteUser(): if user not found or deletion fails, add error flash message "Error deleting user"
- [X] T066 [US5] Add success flow to deleteUser(): redirect to /user-list with flash attribute "User deleted successfully"
- [X] T067 [US5] Update Delete button in user-list.jsp with JavaScript onclick confirmation: "Are you sure you want to delete this user?"
- [X] T068 [US5] Verify User Story 5: Click Delete, cancel confirmation - user remains; click Delete, confirm - user removed and success message shows

**Checkpoint**: All user stories should now be independently functional - full CRUD operations complete

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories and final verification

- [X] T069 [P] Add CSS styling file in src/main/webapp/static/css/style.css for consistent layout and form styling
- [X] T070 [P] Update header.jsp to include CSS stylesheet reference
- [X] T071 [P] Add form styling classes to user-form.jsp for better visual presentation
- [X] T072 [P] Add table styling classes to user-list.jsp for better visual presentation
- [X] T073 Verify all URL mappings work correctly: /, /home, /user-list, /user-form, /user-form?id=1, /user/save, /user/delete?id=1
- [X] T074 Verify flash attributes display correctly for success and error messages across all operations
- [X] T075 Verify validation messages display correctly for all field-level and business rule validations
- [X] T076 Verify Post-Redirect-Get pattern prevents duplicate submissions on browser refresh
- [X] T077 Run full build: `mvn clean package` to create WAR file
- [X] T078 Verify WAR deployment: Deploy to servlet container (Tomcat/Jetty) and test all functionality
- [X] T079 Verify constitutional compliance: Confirm no Struts dependencies remain, Jakarta namespace used throughout, Java 21 compatibility
- [X] T080 Document migration completion: Update progress.md or create migration completion report

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3-7)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel (if staffed)
  - Or sequentially in priority order (P1 → P2 → P3 → P4 → P5)
- **Polish (Phase 8)**: Depends on all user stories being complete

### User Story Dependencies

- **User Story 1 (P1) - Home Page**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 2 (P2) - User List**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 3 (P3) - Create User**: Can start after Foundational (Phase 2) - Uses UserController, should be done after US2
- **User Story 4 (P4) - Edit User**: Depends on US3 (shares same form and controller methods) - Should be done after US3
- **User Story 5 (P5) - Delete User**: Can start after Foundational (Phase 2) - Uses UserController, integrates with US2 (user list)

### Within Each User Story

- Controllers before JSP views (views depend on controller mappings)
- Core implementation before integration
- Story complete and verified before moving to next priority

### Parallel Opportunities

- All Setup tasks marked [P] can run in parallel (T003-T007)
- Foundational JSP includes marked [P] can run in parallel (T022-T024)
- Once Foundational phase completes:
  - US1 (Home Page) can run independently
  - US2 (User List) can run independently
  - After US2 completes, US3, US4, US5 can be developed
- Polish phase tasks marked [P] can run in parallel (T069-T072)

---

## Parallel Example: Setup Phase

```bash
# Launch dependency configuration tasks together:
Task T003: "Add Jakarta dependencies to pom.xml"
Task T004: "Add H2 database dependency to pom.xml"
Task T005: "Add Jakarta validation dependencies to pom.xml"
Task T006: "Add test dependencies to pom.xml"
Task T007: "Configure Maven compiler plugin for Java 21"
```

## Parallel Example: Foundational Phase

```bash
# Launch JSP common includes together:
Task T022: "Create header.jsp"
Task T023: "Create menu.jsp"
Task T024: "Create footer.jsp"
```

---

## Implementation Strategy

### MVP First (User Stories 1 & 2)

1. Complete Phase 1: Setup (T001-T010)
2. Complete Phase 2: Foundational (T011-T025) - CRITICAL, blocks all stories
3. Complete Phase 3: User Story 1 - Home Page (T026-T032)
4. Complete Phase 4: User Story 2 - User List (T033-T043)
5. **STOP and VALIDATE**: Test home page and user list independently
6. **Compilation Check**: Run `mvn clean compile` - must succeed
7. Deploy/demo if ready (minimal viable product with read-only functionality)

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 (Home) → Test independently → Deploy/Demo
3. Add User Story 2 (List) → Test independently → Deploy/Demo (Read-only MVP)
4. Add User Story 3 (Create) → Test independently → Deploy/Demo (Can add users)
5. Add User Story 4 (Edit) → Test independently → Deploy/Demo (Can modify users)
6. Add User Story 5 (Delete) → Test independently → Deploy/Demo (Full CRUD)
7. Polish and final verification → Production ready
8. Each story adds value without breaking previous stories

### Parallel Team Strategy

With multiple developers:

1. Team completes Setup + Foundational together (T001-T025)
2. Once Foundational is done:
   - Developer A: User Story 1 (Home Page) - T026-T032
   - Developer B: User Story 2 (User List) - T033-T043
3. After US1 & US2 complete:
   - Developer A: User Story 3 (Create) - T044-T055
   - Developer B: User Story 5 (Delete) - T063-T068
   - Developer C: User Story 4 (Edit) - T056-T062
4. All converge on Phase 8 (Polish) together

---

## Task Summary

**Total Tasks**: 80

### Task Count by Phase
- **Phase 1 (Setup)**: 10 tasks
- **Phase 2 (Foundational)**: 15 tasks (BLOCKING)
- **Phase 3 (US1 - Home Page)**: 7 tasks
- **Phase 4 (US2 - User List)**: 11 tasks
- **Phase 5 (US3 - Create User)**: 12 tasks
- **Phase 6 (US4 - Edit User)**: 7 tasks
- **Phase 7 (US5 - Delete User)**: 6 tasks
- **Phase 8 (Polish)**: 12 tasks

### Parallel Opportunities Identified
- Setup phase: 5 parallel tasks (dependencies)
- Foundational phase: 3 parallel tasks (JSP includes)
- Polish phase: 4 parallel tasks (CSS and styling)

### Independent Test Criteria
- **US1**: Home page displays and navigation works
- **US2**: User list shows all users with correct data
- **US3**: New users can be created with validation
- **US4**: Existing users can be edited with validation
- **US5**: Users can be deleted with confirmation

### Suggested MVP Scope
**Minimum Viable Product**: Phase 1 + Phase 2 + Phase 3 + Phase 4
- Provides home page and read-only user list functionality
- Demonstrates successful Struts to Spring MVC migration
- Foundation for adding CRUD operations incrementally
- **Tasks**: T001-T043 (43 tasks)

---

## Format Validation

✅ **All tasks follow checklist format**: 
- Checkbox `- [ ]` at start
- Sequential Task ID (T001-T080)
- [P] marker for parallelizable tasks
- [Story] label for user story tasks (US1-US5)
- Clear description with exact file paths

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Run `mvn clean compile` after completing each phase to verify compilation
- Constitutional compliance: No Struts dependencies, Jakarta namespace only, Java 21, code-level migration only
- Tests not included per specification focus on code migration and compilation verification
