# Tasks: Struts to Spring MVC Migration

**Input**: Design documents from `/specs/001-struts-springmvc-migration/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: Tests are not explicitly requested in the feature specification - focusing on compilation and functionality verification.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`
- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions
Based on plan.md: Web application with `src/main/java`, `src/main/webapp`, `src/main/resources` structure

## Phase 1: Setup (Project Initialization)

**Purpose**: Prepare project structure and dependencies for Spring MVC migration

- [x] T001 Update Maven dependencies in pom.xml to remove Struts 2 artifacts
- [x] T002 Add Spring MVC dependencies in pom.xml (spring-webmvc, spring-context, spring-web)
- [x] T003 Create Spring MVC configuration directory at src/main/java/com/example/config/
- [x] T004 Verify project compiles with new dependencies using mvn clean compile

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core framework infrastructure that all user stories depend on

- [x] T005 Create Spring MVC configuration class WebMvcConfig.java in src/main/java/com/example/config/
- [x] T006 Update web.xml in src/main/webapp/WEB-INF/ to use Spring DispatcherServlet
- [x] T007 Remove struts.xml configuration file from src/main/resources/
- [x] T008 Add JSP tag library declarations for Spring Form and JSTL to all JSP files
- [x] T009 Verify Spring context loads properly with mvn clean compile

## Phase 3: User Story 1 - Core Framework Migration (Priority P1)

**Goal**: Migrate Struts Actions to Spring Controllers and ensure successful compilation
**Independent Test**: `mvn clean compile` succeeds and all Java files compile without Struts dependencies

### Implementation Tasks

- [x] T010 [US1] Create IndexController.java in src/main/java/com/example/controller/ to replace IndexAction
- [x] T011 [US1] Create UserController.java in src/main/java/com/example/controller/ to replace UserAction
- [x] T012 [US1] Add @Service annotation to UserService.java in src/main/java/com/example/service/
- [x] T013 [US1] Implement constructor injection in UserController for UserService dependency
- [x] T014 [US1] Add @RequestMapping annotations for all user operations in UserController
- [x] T015 [US1] Delete IndexAction.java from src/main/java/com/example/action/
- [x] T016 [US1] Delete UserAction.java from src/main/java/com/example/action/
- [x] T017 [US1] Remove action package directory src/main/java/com/example/action/
- [x] T018 [US1] Verify compilation with mvn clean compile - no Struts imports remaining

## Phase 4: User Story 2 - View Layer Migration (Priority P2)

**Goal**: Convert JSP pages from Struts tags to Spring Form tags and JSTL
**Independent Test**: Access all JSP pages through controllers and verify forms/links work without Struts tags

### Implementation Tasks

- [ ] T019 [P] [US2] Convert Struts form tags to Spring form tags in src/main/webapp/user-form.jsp
- [ ] T020 [P] [US2] Convert Struts iterator tags to JSTL c:forEach in src/main/webapp/user-list.jsp
- [ ] T021 [P] [US2] Convert Struts property tags to EL expressions in src/main/webapp/user-list.jsp
- [ ] T022 [P] [US2] Convert Struts URL tags to Spring URL helpers in src/main/webapp/index.jsp
- [ ] T023 [P] [US2] Update navigation links in src/main/webapp/common/header.jsp to use Spring URLs
- [ ] T024 [P] [US2] Update footer includes in src/main/webapp/common/footer.jsp if needed
- [ ] T025 [US2] Implement Spring form error handling using form:errors in src/main/webapp/user-form.jsp
- [ ] T026 [US2] Test all JSP pages render correctly with mvn jetty:run
- [ ] T027 [US2] Verify all forms submit correctly to Spring MVC controllers

## Phase 5: User Story 3 - Dependency Injection Migration (Priority P3)

**Goal**: Replace manual singleton pattern with Spring dependency injection
**Independent Test**: Verify controllers access services through @Autowired and Spring manages service lifecycle

### Implementation Tasks

- [ ] T028 [US3] Enable component scanning in WebMvcConfig.java for com.example package
- [ ] T029 [US3] Remove singleton getInstance() method from UserService.java
- [ ] T030 [US3] Add @Autowired constructor to IndexController in src/main/java/com/example/controller/
- [ ] T031 [US3] Update UserController constructor to use Spring dependency injection
- [ ] T032 [US3] Remove manual UserService instantiation from all controller classes
- [ ] T033 [US3] Verify Spring context properly wires all dependencies with mvn clean package
- [ ] T034 [US3] Test application startup and verify all controllers function correctly

## Phase 6: Polish & Integration

**Purpose**: Final verification and cross-cutting concerns

- [ ] T035 Perform comprehensive compilation check with mvn clean compile
- [ ] T036 Execute full build verification with mvn clean package  
- [ ] T037 Run application with mvn jetty:run and test all CRUD operations
- [ ] T038 Verify all success criteria are met per specification
- [ ] T039 Remove any remaining Struts imports or references from codebase
- [ ] T040 Update existing tests in src/test/java/com/example/service/ if needed for Spring context

## Dependencies & Execution Strategy

### User Story Dependencies
```
Setup (T001-T004) → Foundational (T005-T009) → US1 (T010-T018) → US2 (T019-T027) → US3 (T028-T034) → Polish (T035-T040)
```

### Parallel Execution Opportunities

**Phase 3 (US1)**: Controllers can be created in parallel (T010, T011) as they operate on different files

**Phase 4 (US2)**: All JSP conversion tasks (T019-T024) can run in parallel as they modify different files

**Minimal Dependencies**: Most tasks within each phase can be parallelized since they modify different files

### MVP Strategy

**Minimum Viable Product**: User Story 1 (Core Framework Migration)
- Provides: Working Spring MVC application that compiles successfully  
- Delivers: Core migration functionality with basic controller structure
- Success Criteria: Compilation success and basic framework replacement

**Incremental Delivery**:
1. **MVP**: Complete Phase 3 (US1) = Basic working Spring MVC app
2. **Enhanced**: Add Phase 4 (US2) = Full UI functionality with Spring tags  
3. **Complete**: Add Phase 5 (US3) = Full Spring dependency injection

## Task Summary

**Total Tasks**: 40
- **Setup Phase**: 4 tasks
- **Foundational Phase**: 5 tasks  
- **User Story 1 (P1)**: 9 tasks
- **User Story 2 (P2)**: 9 tasks
- **User Story 3 (P3)**: 7 tasks
- **Polish Phase**: 6 tasks

**Parallel Opportunities**: 8 tasks marked with [P] can run concurrently
**Independent Test Criteria**: Each user story has clear verification methods
**MVP Scope**: Tasks T001-T018 (22 tasks) provide minimum viable Spring MVC migration