# Tasks: Spring MVC Migration

**Feature**: Struts Demo to Spring MVC Migration  
**Project**: springmvcnewapp  
**Input Documents**: plan.md, specs.md, constitution.md  

## Format: `- [ ] [TaskID] [P?] [Story?] Description with file path`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3, US4, US5, US6)
- **TaskID**: Sequential task number (T001, T002, etc.)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and Maven configuration

- [x] T001 Create project directory structure: `springmvcnewapp/src/main/java/com/example/newapp/` with subdirectories: config/, controller/, service/, service/impl/, model/
- [x] T002 Create test directory structure: `springmvcnewapp/src/test/java/com/example/newapp/` with subdirectories: controller/, service/
- [x] T003 Create JSP directory structure: `springmvcnewapp/src/main/webapp/WEB-INF/jsp/` with subdirectories: layout/, users/
- [x] T004 Update Maven dependencies in `springmvcnewapp/pom.xml`: Set Java version to 21, remove all Struts dependencies (struts2-core, struts2-tiles-plugin, etc.)
- [x] T005 Add Spring MVC dependencies in `springmvcnewapp/pom.xml`: spring-webmvc 6.1.0, spring-context, spring-web
- [x] T006 Add Jakarta dependencies in `springmvcnewapp/pom.xml`: jakarta.servlet-api 6.0.0, jakarta.servlet.jsp.jstl-api 3.0.0, jakarta.validation-api 3.0.2
- [x] T007 Add Hibernate Validator dependency in `springmvcnewapp/pom.xml`: hibernate-validator 8.0.1.Final
- [x] T008 Add H2 database dependency in `springmvcnewapp/pom.xml`: h2 2.2.224
- [x] T009 Add JUnit 5 dependencies in `springmvcnewapp/pom.xml`: junit-jupiter-api and junit-jupiter-engine 5.10.1 (test scope)
- [x] T010 Add Mockito dependencies in `springmvcnewapp/pom.xml`: mockito-core and mockito-junit-jupiter 5.7.0 (test scope)
- [x] T011 Add Spring Test dependency in `springmvcnewapp/pom.xml`: spring-test 6.1.0 (test scope)
- [x] T012 Configure Maven compiler plugin in `springmvcnewapp/pom.xml`: Set source and target to 21
- [x] T013 Configure Maven WAR plugin in `springmvcnewapp/pom.xml`: Set failOnMissingWebXml to false
- [x] T014 Configure JaCoCo plugin in `springmvcnewapp/pom.xml`: Add coverage reporting with 80% minimum threshold
- [x] T015 Verify Maven configuration: Run `mvn clean compile` and ensure build succeeds
- [x] T016 Create `.gitignore` file in `springmvcnewapp/` with Maven build artifacts (target/, .idea/, *.iml)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core Spring infrastructure that MUST be complete before ANY user story implementation

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T017 Create WebMvcConfig class in `springmvcnewapp/src/main/java/com/example/newapp/config/WebMvcConfig.java` with @Configuration, @EnableWebMvc, @ComponentScan annotations
- [x] T018 Configure ViewResolver bean in `springmvcnewapp/src/main/java/com/example/newapp/config/WebMvcConfig.java`: Set prefix to /WEB-INF/jsp/ and suffix to .jsp
- [x] T019 Configure resource handlers in `springmvcnewapp/src/main/java/com/example/newapp/config/WebMvcConfig.java`: Map /resources/** to /resources/ directory
- [x] T020 Configure default servlet handling in `springmvcnewapp/src/main/java/com/example/newapp/config/WebMvcConfig.java`
- [x] T021 Update web.xml in `springmvcnewapp/src/main/webapp/WEB-INF/web.xml`: Replace Struts filter with Spring DispatcherServlet
- [x] T022 Configure DispatcherServlet context in `springmvcnewapp/src/main/webapp/WEB-INF/web.xml`: Set contextClass to AnnotationConfigWebApplicationContext and contextConfigLocation to WebMvcConfig
- [x] T023 Remove Tiles listener and configuration from `springmvcnewapp/src/main/webapp/WEB-INF/web.xml`
- [x] T024 Delete tiles.xml from `springmvcnewapp/src/main/webapp/WEB-INF/` (if exists)
- [x] T025 Create User model in `springmvcnewapp/src/main/java/com/example/newapp/model/User.java`: Copy from struts-demo and update package to com.example.newapp.model
- [x] T026 Add Jakarta validation annotations to User model in `springmvcnewapp/src/main/java/com/example/newapp/model/User.java`: @NotNull, @NotEmpty for firstName/lastName/email, @Email for email
- [x] T027 Create UserService interface (optional) in `springmvcnewapp/src/main/java/com/example/newapp/service/UserService.java`
- [x] T028 Create UserServiceImpl in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Add @Service annotation, remove singleton pattern
- [x] T029 Implement getAllUsers() method in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Return List<User> from H2 database
- [x] T030 Implement getUserById() method in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Return User by ID or null
- [x] T031 Implement save() method in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Insert if new (id is null), update if exists
- [x] T032 Implement deleteUser() method in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Delete user by ID
- [x] T033 Initialize H2 database in UserServiceImpl constructor in `springmvcnewapp/src/main/java/com/example/newapp/service/impl/UserServiceImpl.java`: Create users table and insert sample data
- [x] T034 Verify Spring context loads: Run `mvn clean compile` and ensure no errors

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Home Page Display (Priority: P1) 🎯 MVP

**Goal**: Display application home page with navigation to user management features

**Independent Test**: Navigate to / or /home and verify home page displays with links to user list and add user

### Implementation for User Story 1

- [x] T035 [US1] Create HomeController in `springmvcnewapp/src/main/java/com/example/newapp/controller/HomeController.java`: Add @Controller annotation
- [x] T036 [US1] Implement home() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/HomeController.java`: Add @GetMapping for "/" and "/home", return "home" view
- [x] T037 [US1] Create header.jsp layout component in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/header.jsp`: Application title and common HTML head elements
- [x] T038 [US1] Create menu.jsp layout component in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/menu.jsp`: Navigation menu with links to Home and User List using JSTL <c:url>
- [x] T039 [US1] Create footer.jsp layout component in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/layout/footer.jsp`: Copyright notice and closing HTML tags
- [x] T040 [US1] Create home.jsp in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/home.jsp`: Include header, menu, footer; display welcome message, feature list, quick start section with links
- [x] T041 [US1] Replace all Struts tags with JSTL in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/home.jsp`: Use <c:url> for links instead of <s:url>
- [x] T042 [US1] Test HomeController: Create `springmvcnewapp/src/test/java/com/example/newapp/controller/HomeControllerTest.java` with @WebMvcTest(HomeController.class)
- [x] T043 [US1] Add test for GET / endpoint in `springmvcnewapp/src/test/java/com/example/newapp/controller/HomeControllerTest.java`: Verify status 200 and view name "home"
- [x] T044 [US1] Add test for GET /home endpoint in `springmvcnewapp/src/test/java/com/example/newapp/controller/HomeControllerTest.java`: Verify status 200 and view name "home"
- [x] T045 [US1] Run tests: Execute `mvn test` and verify HomeControllerTest passes

**Checkpoint**: User Story 1 complete - home page functional and tested

---

## Phase 4: User Story 2 - List All Users (Priority: P1)

**Goal**: Display list of all users in a table with edit and delete actions

**Independent Test**: Navigate to /users and verify user list displays all users from database with Edit and Delete buttons

### Implementation for User Story 2

- [x] T046 [US2] Create UserController in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @Controller and @RequestMapping("/users")
- [x] T047 [US2] Add constructor injection for UserService in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Use @Autowired annotation
- [x] T048 [US2] Implement listUsers() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @GetMapping, retrieve users from service, add to model, return "users/user-list"
- [x] T049 [US2] Create user-list.jsp in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Include header, menu, footer layout components
- [x] T050 [US2] Add users table in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Use <c:forEach> to iterate over users (replace <s:iterator>), display ID, firstName, lastName, email, phone
- [x] T051 [US2] Add Edit button for each user in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Link to /users/edit?userId=${user.id} using <c:url>
- [x] T052 [US2] Add Delete button for each user in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Link to /users/delete?userId=${user.id} with JavaScript confirmation
- [x] T053 [US2] Add "Add New User" button in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Link to /users/new
- [x] T054 [US2] Handle empty user list in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Display "No users found" message using <c:if>
- [x] T055 [US2] Display flash messages in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-list.jsp`: Show success/error messages from redirectAttributes
- [x] T056 [US2] Test UserController listUsers: Create `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java` with @WebMvcTest(UserController.class)
- [x] T057 [US2] Mock UserService in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Use @MockBean annotation
- [x] T058 [US2] Add test for GET /users in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify status 200, view name "users/user-list", model contains "users"
- [x] T059 [US2] Run tests: Execute `mvn test` and verify UserControllerTest passes

**Checkpoint**: User Story 2 complete - user list displays and navigates correctly

---

## Phase 5: User Story 3 - Create New User (Priority: P1)

**Goal**: Create new user with form validation

**Independent Test**: Navigate to /users/new, fill form, submit, and verify user is created and appears in user list

### Implementation for User Story 3

- [x] T060 [US3] Implement showNewUserForm() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @GetMapping("/new"), create new User, add to model, return "users/user-form"
- [x] T061 [US3] Implement saveUser() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @PostMapping, use @Valid and BindingResult for validation
- [x] T062 [US3] Handle validation errors in saveUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: If errors exist, return "users/user-form"
- [x] T063 [US3] Save user in saveUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Call userService.save(), add flash message, redirect to /users
- [x] T064 [US3] Handle exceptions in saveUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Catch exceptions, add error flash message
- [x] T065 [US3] Create user-form.jsp in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Include header, menu, footer layout components
- [x] T066 [US3] Add form with Spring Form tags in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:form> with modelAttribute="user", method="post", action="/users"
- [x] T067 [US3] Add firstName field in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:input path="firstName">, add <form:errors> for validation
- [x] T068 [US3] Add lastName field in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:input path="lastName">, add <form:errors> for validation
- [x] T069 [US3] Add email field in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:input path="email" type="email">, add <form:errors> for validation
- [x] T070 [US3] Add phone field in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:input path="phone"> (optional field)
- [x] T071 [US3] Add hidden id field in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Use <form:hidden path="id"/> to distinguish create vs update
- [x] T072 [US3] Add Save and Cancel buttons in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Cancel links back to /users
- [x] T073 [US3] Add dynamic form title in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Display "Add New User" if id is null, "Edit User" if id exists
- [x] T074 [US3] Test showNewUserForm in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify status 200, view name, model contains new User
- [x] T075 [US3] Test saveUser with valid data in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify redirect to /users, flash message set
- [x] T076 [US3] Test saveUser with validation errors in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify returns form view, BindingResult has errors
- [x] T077 [US3] Run tests: Execute `mvn test` and verify all UserController tests pass

**Checkpoint**: User Story 3 complete - new user creation functional with validation

---

## Phase 6: User Story 4 - Edit Existing User (Priority: P1)

**Goal**: Edit existing user information using the same form as create

**Independent Test**: Click Edit button for a user, modify data, submit, and verify user is updated in list

### Implementation for User Story 4

- [x] T078 [US4] Implement editUser() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @GetMapping("/edit"), accept @RequestParam userId
- [x] T079 [US4] Load user in editUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Call userService.getUserById(userId), add to model
- [x] T080 [US4] Handle user not found in editUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Throw ResponseStatusException with 404 status
- [x] T081 [US4] Return form view in editUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Return "users/user-form" (reuse same form as create)
- [x] T082 [US4] Update saveUser() to handle both create and update in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Check if user.id is null for create vs update message
- [x] T083 [US4] Test editUser with valid ID in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify status 200, view name, model contains loaded user
- [x] T084 [US4] Test editUser with invalid ID in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify 404 status or exception thrown
- [x] T085 [US4] Test saveUser update scenario in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify user.id is not null, redirect to /users, update flash message
- [x] T086 [US4] Run tests: Execute `mvn test` and verify all tests pass

**Checkpoint**: User Story 4 complete - user editing functional

---

## Phase 7: User Story 5 - Delete User (Priority: P2)

**Goal**: Delete user with confirmation

**Independent Test**: Click Delete button for a user, confirm deletion, and verify user is removed from list

### Implementation for User Story 5

- [ ] T087 [US5] Implement deleteUser() method in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Add @GetMapping("/delete"), accept @RequestParam userId
- [ ] T088 [US5] Delete user in deleteUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Call userService.deleteUser(userId), add success flash message
- [ ] T089 [US5] Handle deletion errors in deleteUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Catch exceptions, add error flash message
- [ ] T090 [US5] Redirect after deletion in deleteUser() in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Always redirect to /users
- [ ] T091 [US5] Test deleteUser with valid ID in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Verify redirect to /users, success flash message
- [ ] T092 [US5] Test deleteUser with error in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Mock service to throw exception, verify error message
- [ ] T093 [US5] Run tests: Execute `mvn test` and verify all tests pass

**Checkpoint**: User Story 5 complete - user deletion functional

---

## Phase 8: User Story 6 - Form Validation (Priority: P1)

**Goal**: Display clear validation messages for invalid form input

**Independent Test**: Submit user form with empty required fields and verify validation error messages appear

### Implementation for User Story 6

- [ ] T094 [US6] Verify validation annotations in User model in `springmvcnewapp/src/main/java/com/example/newapp/model/User.java`: Ensure @NotNull, @NotEmpty on firstName/lastName/email, @Email on email
- [ ] T095 [US6] Add @Size constraints in User model in `springmvcnewapp/src/main/java/com/example/newapp/model/User.java`: Max 50 chars for firstName/lastName, max 100 for email, max 20 for phone
- [ ] T096 [US6] Verify validation in controller in `springmvcnewapp/src/main/java/com/example/newapp/controller/UserController.java`: Ensure @Valid and BindingResult are used in saveUser()
- [ ] T097 [US6] Style validation errors in `springmvcnewapp/src/main/webapp/WEB-INF/jsp/users/user-form.jsp`: Add CSS class "error" with red color for <form:errors>
- [ ] T098 [US6] Test validation for required fields in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Submit empty form, verify errors for firstName, lastName, email
- [ ] T099 [US6] Test email validation in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Submit invalid email format, verify email validation error
- [ ] T100 [US6] Test validation passes with valid data in `springmvcnewapp/src/test/java/com/example/newapp/controller/UserControllerTest.java`: Submit valid user, verify no validation errors
- [ ] T101 [US6] Run tests: Execute `mvn test` and verify validation tests pass

**Checkpoint**: User Story 6 complete - form validation working correctly

---

## Phase 9: Technical Story - Service Layer Tests (Priority: P1)

**Goal**: Comprehensive unit tests for UserService with 90% coverage

**Independent Test**: Run `mvn test` and verify all service tests pass with adequate coverage

### Implementation

- [ ] T102 Create UserServiceTest in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Use @ExtendWith(MockitoExtension.class) if mocking needed
- [ ] T103 Test getAllUsers() in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify returns all users from database
- [ ] T104 Test getUserById() with valid ID in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify returns correct user
- [ ] T105 Test getUserById() with invalid ID in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify returns null
- [ ] T106 Test save() for new user in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify user is inserted with generated ID
- [ ] T107 Test save() for existing user in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify user is updated
- [ ] T108 Test deleteUser() with valid ID in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify user is deleted
- [ ] T109 Test deleteUser() with invalid ID in `springmvcnewapp/src/test/java/com/example/newapp/service/UserServiceTest.java`: Verify handles gracefully (no exception)
- [ ] T110 Run service tests: Execute `mvn test` and verify all UserServiceTest tests pass
- [ ] T111 Check service coverage: Run `mvn test jacoco:report` and verify UserService has ≥90% coverage

**Checkpoint**: Service layer fully tested

---

## Phase 10: Polish & Cross-Cutting Concerns

**Purpose**: Final improvements, documentation, and verification

- [ ] T112 [P] Run full test suite: Execute `mvn clean test` and verify all tests pass
- [ ] T113 [P] Generate coverage report: Run `mvn clean test jacoco:report` and verify ≥80% overall coverage
- [ ] T114 Verify no Struts dependencies: Run `mvn dependency:tree` and confirm no struts2-* dependencies exist
- [ ] T115 Verify no Tiles dependencies: Run `mvn dependency:tree` and confirm no tiles dependencies exist
- [ ] T116 [P] Add JavaDoc comments to all public methods in controllers and services
- [ ] T117 [P] Format code consistently: Ensure all Java files follow code conventions
- [ ] T118 [P] Remove unused imports from all Java files
- [ ] T119 Create README.md in `springmvcnewapp/README.md`: Document project structure, build instructions, deployment steps
- [ ] T120 Document build commands in `springmvcnewapp/README.md`: Include mvn clean compile, mvn test, mvn clean package
- [ ] T121 Document deployment instructions in `springmvcnewapp/README.md`: Include Tomcat/Jetty deployment steps
- [ ] T122 Create .gitignore in `springmvcnewapp/.gitignore` (if not exists): Exclude target/, .idea/, *.iml, *.class
- [ ] T123 Build WAR file: Run `mvn clean package` and verify springmvc-demo.war is created in target/
- [ ] T124 Manual testing - Home page: Start application and navigate to / and /home, verify display
- [ ] T125 Manual testing - User list: Navigate to /users, verify all users display with Edit and Delete buttons
- [ ] T126 Manual testing - Create user: Navigate to /users/new, create new user, verify appears in list
- [ ] T127 Manual testing - Edit user: Click Edit for a user, modify data, save, verify updated in list
- [ ] T128 Manual testing - Delete user: Click Delete for a user, confirm, verify removed from list
- [ ] T129 Manual testing - Validation: Submit empty form, verify validation errors display
- [ ] T130 Final verification: Run `mvn clean compile test package` and verify all steps succeed

---

## Dependencies & Execution Order

### Phase Dependencies

1. **Setup (Phase 1)**: No dependencies - can start immediately
2. **Foundational (Phase 2)**: Depends on Setup completion - **BLOCKS all user stories**
3. **User Stories (Phases 3-8)**: All depend on Foundational phase completion
   - US1 (Home Page): Can start after Phase 2
   - US2 (List Users): Can start after Phase 2
   - US3 (Create User): Can start after Phase 2, integrates with US6
   - US4 (Edit User): Can start after Phase 2, reuses US3 form
   - US5 (Delete User): Can start after Phase 2
   - US6 (Validation): Can start after Phase 2, enhances US3 and US4
4. **Service Tests (Phase 9)**: Can be done in parallel with user stories or after
5. **Polish (Phase 10)**: Depends on all desired user stories being complete

### User Story Dependencies

- **US1 (Home Page)**: Independent - creates navigation structure
- **US2 (List Users)**: Independent - displays users
- **US3 (Create User)**: Independent - creates new users (enhanced by US6)
- **US4 (Edit User)**: Reuses US3 form component
- **US5 (Delete User)**: Independent - removes users
- **US6 (Validation)**: Enhances US3 and US4 with error handling

### Critical Path

The minimum viable product (MVP) path:
1. Phase 1 (Setup) → Phase 2 (Foundational) → US1 (Home) → US2 (List) → US3 (Create) → US6 (Validation) → Phase 10 (Polish)

### Parallel Opportunities

- **Phase 1**: Tasks T004-T014 (Maven dependencies) can be done together
- **Phase 2**: Layout JSP files (T037-T039) can be created in parallel
- **User Stories**: Once Phase 2 is complete, multiple user stories can be worked on in parallel by different developers
- **Phase 10**: Documentation tasks (T116-T121) can be done in parallel

---

## Parallel Execution Example

### Sequential Execution (Single Developer)
```bash
# Day 1: Foundation (8 hours)
Phase 1 (Setup) → Phase 2 (Foundational)

# Day 2: Core Features (8 hours)
US1 (Home Page) → US2 (List Users) → US3 (Create User)

# Day 3: Additional Features & Tests (8 hours)
US4 (Edit User) → US5 (Delete User) → US6 (Validation) → Phase 9 (Service Tests)

# Day 4: Polish (4 hours)
Phase 10 (Polish & Verification)
```

### Parallel Execution (Team of 3)
```bash
# Day 1: Foundation (all team members)
Phase 1 (Setup) → Phase 2 (Foundational)

# Day 2: Parallel User Stories
Developer 1: US1 (Home Page) + US2 (List Users)
Developer 2: US3 (Create User) + US6 (Validation)
Developer 3: US4 (Edit User) + US5 (Delete User)

# Day 3: Testing & Polish
Developer 1: Phase 9 (Service Tests)
Developer 2: Manual Testing (T124-T129)
Developer 3: Documentation (T119-T122)

# All: Final Verification (T130)
```

---

## Implementation Strategy

### MVP First Approach

**Minimum Viable Product**: Complete a working application with basic functionality first
- Phase 1 + Phase 2 (Foundation)
- US1 (Home Page) - Navigation
- US2 (List Users) - Core feature
- US3 (Create User) + US6 (Validation) - Basic CRUD
- Basic Polish (build and deploy)

**Then incrementally add**:
- US4 (Edit User) - Enhanced CRUD
- US5 (Delete User) - Complete CRUD
- Phase 9 (Comprehensive Testing)
- Complete Polish (documentation, manual testing)

### Verification at Each Step

**After each task**:
1. Run `mvn clean compile` to verify build
2. Mark task complete in this file: `- [x] TaskID`
3. Commit changes with descriptive message

**After each user story**:
1. Run `mvn test` to verify tests pass
2. Manually test the feature
3. Verify integration with other features
4. Update progress tracking

**After each phase**:
1. Run `mvn clean test` for full test suite
2. Review code for quality
3. Update documentation
4. Team review/demo

---

## Progress Tracking

Track completion by marking tasks:
- `- [ ]` = Not started
- `- [x]` = Complete

Update this file after completing each task to maintain progress visibility.

---

## Task Summary

**Total Tasks**: 130
**Setup Tasks**: 16 (T001-T016)
**Foundational Tasks**: 18 (T017-T034)
**User Story Tasks**: 77 (T035-T111)
  - US1 (Home Page): 11 tasks (T035-T045)
  - US2 (List Users): 14 tasks (T046-T059)
  - US3 (Create User): 18 tasks (T060-T077)
  - US4 (Edit User): 9 tasks (T078-T086)
  - US5 (Delete User): 7 tasks (T087-T093)
  - US6 (Validation): 8 tasks (T094-T101)
  - Service Tests: 10 tasks (T102-T111)
**Polish Tasks**: 19 (T112-T130)

**Parallel Opportunities**: 25+ tasks marked with [P]

**MVP Scope**: Phases 1-3 + US3 + US6 + Core Polish = ~60 tasks for working application

---

**Document Version**: 1.0  
**Created**: 2025-12-02  
**Status**: Ready for Implementation  
**Next Step**: Begin Phase 1 (Setup)
