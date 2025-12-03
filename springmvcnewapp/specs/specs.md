# Struts to Spring MVC Migration Specification

**Feature Name**: Migrate Struts Demo Application to Spring MVC  
**Created**: 2025-12-03  
**Status**: Draft  
**Priority**: High

---

## Overview

Migrate the existing Apache Struts 2 user management application to Spring MVC framework while maintaining all existing functionality. The application provides CRUD operations for user entities with a web-based interface.

### Business Value

- Modernize technology stack to Spring MVC with Jakarta namespace and Java 21
- Improve maintainability and align with current industry standards
- Enable future enhancements through modern Spring ecosystem
- Maintain 100% feature parity with existing Struts application

---

## User Stories & Acceptance Criteria

### Epic: User Management Migration

#### User Story 1: Home Page Display

**As a** user  
**I want** to view the application home page  
**So that** I can understand what the application does and navigate to key features

**Acceptance Criteria**:
1. Home page displays application title "Spring MVC Demo Application"
2. Application description and feature list are visible
3. Quick links to "View Users" and "Add New User" are functional
4. Page loads within 2 seconds
5. Layout includes header, navigation menu, content area, and footer
6. Navigation menu shows: Home, User List, Add User options
7. Database information is displayed (H2 In-Memory)

**Test Scenarios**:
- Navigate to `/` or `/home` - home page renders correctly
- Click "View Users" link - redirects to user list page
- Click "Add New User" link - redirects to user form page
- Click navigation menu items - proper page navigation occurs

---

#### User Story 2: User List View

**As a** user  
**I want** to view all users in a table format  
**So that** I can see who is registered in the system

**Acceptance Criteria**:
1. All users are displayed in a table with columns: ID, First Name, Last Name, Email, Phone, Actions
2. Users are sorted by ID in ascending order
3. Each user row has "Edit" and "Delete" action buttons
4. "Add New User" button is visible at the top
5. When no users exist, display message "No users found. Add your first user!"
6. Table displays at least 3 sample users on initial load
7. Page loads within 2 seconds

**Test Scenarios**:
- Navigate to `/user-list` - all users displayed in table
- Table shows correct data for each user (first name, last name, email, phone)
- Users are ordered by ID
- Empty state message appears when database has no users

---

#### User Story 3: Create New User

**As a** user  
**I want** to create a new user account  
**So that** I can add people to the system

**Acceptance Criteria**:
1. Form displays with fields: First Name*, Last Name*, Email*, Phone
2. Required fields are marked with asterisk (*)
3. Form title shows "Add New User"
4. Submit button labeled "Save User"
5. Cancel button returns to user list without saving
6. Validation errors display next to relevant fields
7. First Name is required (cannot be empty)
8. Last Name is required (cannot be empty)
9. Email is required and must be valid format (e.g., user@domain.com)
10. Phone is optional
11. Email must be unique (no duplicate emails allowed)
12. On successful save, redirect to user list with success message
13. On validation failure, stay on form with error messages

**Test Scenarios**:
- Navigate to `/user-form` - empty form displays
- Submit form with all required fields - user created successfully
- Submit form with missing required field - error message displays
- Submit form with invalid email format - validation error shows
- Submit form with duplicate email - unique constraint error shows
- Click Cancel button - returns to user list without saving

---

#### User Story 4: Edit Existing User

**As a** user  
**I want** to edit an existing user's information  
**So that** I can update their details when they change

**Acceptance Criteria**:
1. Clicking "Edit" on user list loads form pre-filled with user data
2. Form title shows "Edit User"
3. User ID is preserved (hidden field)
4. All validation rules from create apply
5. Email uniqueness check excludes current user
6. Submit button labeled "Save User"
7. Cancel button returns to user list without saving changes
8. On successful save, redirect to user list with success message
9. On validation failure, stay on form with error messages
10. Original data is preserved if update fails

**Test Scenarios**:
- Click Edit button for user ID 1 - form loads with user 1 data
- Update first name and save - changes persist in database
- Change email to existing email (different user) - validation error shows
- Click Cancel after making changes - changes are discarded
- Update with invalid data - error messages display, original data preserved

---

#### User Story 5: Delete User

**As a** user  
**I want** to delete a user account  
**So that** I can remove people who should no longer be in the system

**Acceptance Criteria**:
1. Clicking "Delete" button shows JavaScript confirmation dialog
2. Confirmation message: "Are you sure you want to delete this user?"
3. Clicking "OK" in confirmation deletes the user
4. Clicking "Cancel" in confirmation keeps the user
5. After deletion, redirect to user list
6. Success message displays: "User deleted successfully"
7. Deleted user no longer appears in user list
8. User data is permanently removed from database

**Test Scenarios**:
- Click Delete button - confirmation dialog appears
- Confirm deletion - user removed from database and list
- Cancel deletion - user remains in database and list
- Delete user and reload page - user does not reappear

---

## Functional Requirements

### FR1: Application Configuration
- Application uses Spring MVC framework with Jakarta namespace
- Java 21 as runtime version
- Maven as build tool
- H2 in-memory database for data persistence
- JSP with JSTL for view rendering
- No Apache Tiles dependency (use JSP includes instead)

### FR2: Layout & Navigation
- Consistent layout across all pages: header, navigation menu, content, footer
- Header displays: "Spring MVC Demo Application"
- Navigation menu provides links to: Home, User List, Add User
- Footer displays copyright and framework information
- Layout implemented using JSP includes (not Tiles)

### FR3: User Data Model
- User entity with fields: id (Long), firstName (String), lastName (String), email (String), phone (String)
- ID auto-generated on creation
- Email must be unique across all users
- First name, last name, and email are required
- Phone is optional

### FR4: Data Validation
- Client-side: Required field indicators on form
- Server-side: Jakarta validation annotations on User model
- Email format validation using standard email pattern
- Unique email constraint enforced at service layer
- Validation errors displayed next to relevant form fields
- Generic error message for unexpected failures

### FR5: CRUD Operations
- **Create**: Insert new user via form submission
- **Read**: Display all users in table, view single user in form
- **Update**: Modify existing user data via form submission
- **Delete**: Remove user from database with confirmation

### FR6: User Feedback
- Success messages for: user created, user updated, user deleted
- Error messages for: validation failures, database errors
- Messages displayed using Spring MVC flash attributes
- Messages auto-dismiss or remain until next page load

### FR7: Database Initialization
- On application startup, create `users` table if not exists
- Populate with 3 sample users: John Doe, Jane Smith, Mike Johnson
- Use H2 in-memory database with JDBC or Spring Data JPA

### FR8: URL Mappings
- `/` or `/home` → Home page
- `/user-list` → User list page
- `/user-form` → New user form
- `/user-form?id={id}` → Edit user form
- `/user/save` → Save user (POST)
- `/user/delete?id={id}` → Delete user

---

## Success Criteria

1. **Functional Parity**: All features from Struts application work identically in Spring MVC version
2. **Build Success**: `mvn clean package` completes without errors
3. **Test Coverage**: Unit and integration tests achieve minimum 80% code coverage
4. **Page Load Time**: All pages load within 2 seconds on standard hardware
5. **Validation Works**: All form validation rules prevent invalid data entry
6. **Data Persistence**: CRUD operations correctly modify database state
7. **User Experience**: Navigation flows match original application behavior
8. **No Struts Dependencies**: Maven pom.xml contains zero Struts-related dependencies
9. **Framework Upgrade**: Application runs on Java 21 with Jakarta namespace
10. **Code Quality**: No critical or high-severity static analysis warnings

---

## Key Entities

### User
- **id** (Long): Unique identifier, auto-generated
- **firstName** (String): Required, max 50 characters
- **lastName** (String): Required, max 50 characters
- **email** (String): Required, unique, valid email format, max 100 characters
- **phone** (String): Optional, max 20 characters

### Database Table: users
- **Columns**: id (BIGINT, PRIMARY KEY, AUTO_INCREMENT), first_name (VARCHAR 50, NOT NULL), last_name (VARCHAR 50, NOT NULL), email (VARCHAR 100, NOT NULL, UNIQUE), phone (VARCHAR 20)

---

## User Scenarios & Testing

### Scenario 1: First-Time User Explores Application
1. User navigates to application URL
2. Home page displays with welcome message
3. User reads feature list and database information
4. User clicks "View Users" → redirected to user list showing 3 sample users
5. User clicks "Add New User" → redirected to empty form

**Expected Outcome**: User understands application purpose and can navigate smoothly

---

### Scenario 2: Create Valid User
1. User clicks "Add New User" from navigation or user list
2. Form displays with empty fields
3. User enters: First Name "Alice", Last Name "Williams", Email "alice@example.com", Phone "555-0104"
4. User clicks "Save User"
5. Application validates data (all pass)
6. New user created in database
7. Redirect to user list with success message
8. User list shows 4 users including Alice

**Expected Outcome**: New user appears in list, success message displayed

---

### Scenario 3: Create User with Validation Errors
1. User clicks "Add New User"
2. User enters: First Name "Bob", Email "invalid-email"
3. User leaves Last Name blank
4. User clicks "Save User"
5. Validation fails: Last Name required, Email format invalid
6. Form redisplays with error messages next to Last Name and Email fields
7. User corrects errors and resubmits
8. User created successfully

**Expected Outcome**: Validation prevents bad data, helpful error messages guide user

---

### Scenario 4: Edit Existing User
1. User views user list
2. User clicks "Edit" button for "John Doe"
3. Form loads with John's data pre-filled
4. User changes phone from "555-0101" to "555-9999"
5. User clicks "Save User"
6. Update successful, redirect to user list
7. John's phone now shows "555-9999" in list

**Expected Outcome**: User data updated correctly, changes persist

---

### Scenario 5: Delete User
1. User views user list
2. User clicks "Delete" button for "Jane Smith"
3. Confirmation dialog appears: "Are you sure you want to delete this user?"
4. User clicks "OK"
5. User deleted from database
6. Redirect to user list with success message
7. User list now shows 2 users (Jane removed)

**Expected Outcome**: User removed from system, confirmation prevents accidental deletion

---

### Scenario 6: Attempt Duplicate Email
1. Database has user with email "john.doe@example.com"
2. User creates new user with email "john.doe@example.com"
3. User submits form
4. Validation error: "Email already exists"
5. User changes email and resubmits
6. User created successfully

**Expected Outcome**: Unique constraint enforced, duplicate prevented

---

## Assumptions

1. **Single User Access**: Application is single-user (no authentication/authorization required)
2. **In-Memory Database**: Data resets on application restart (acceptable for demo)
3. **Browser Support**: Modern browsers with JavaScript enabled
4. **Network**: Application runs on localhost for development
5. **Data Volume**: Small dataset (under 1000 users) - no pagination needed
6. **Deployment**: WAR file deployed to servlet container (Tomcat, Jetty)
7. **Error Handling**: Generic error messages for users, detailed logs for developers
8. **Session Management**: Default servlet session management (30-minute timeout)

---

## Dependencies & Constraints

### Dependencies
- Spring MVC framework (latest stable version)
- Spring Context and Spring Core
- Jakarta Servlet API
- JSP and JSTL libraries
- H2 Database (in-memory mode)
- Jakarta Validation API
- JUnit 5 and Mockito for testing
- Maven build tool

### Constraints
- No Apache Struts dependencies allowed
- No Apache Tiles framework (use JSP includes)
- Must use Jakarta namespace (not javax)
- Java 21 minimum version
- Must maintain exact same user-facing functionality as original
- No breaking changes to URL structure
- Must achieve 80% test coverage before completion

---

## Out of Scope

1. User authentication and authorization
2. User roles and permissions
3. Multi-user concurrent access management
4. Data export/import functionality
5. Advanced search and filtering
6. Pagination of user list
7. Persistent database (not in-memory)
8. REST API endpoints
9. Frontend JavaScript frameworks (React, Angular, Vue)
10. Mobile responsive design (beyond basic CSS)
11. Email notifications
12. Audit logging
13. Internationalization (i18n)
14. Performance optimization beyond basic requirements

---

## Edge Cases & Error Handling

### Edge Cases
1. **Empty Database**: Display "No users found" message with link to add first user
2. **Very Long Names**: Truncate display if > 50 characters, store full value
3. **Special Characters**: Support Unicode characters in all text fields
4. **Null Phone Numbers**: Display empty cell in table, allow null in database
5. **Concurrent Edits**: Last write wins (no optimistic locking)

### Error Handling
1. **Database Connection Failure**: Display error page with generic message, log details
2. **Validation Errors**: Show field-level errors, preserve entered data
3. **Delete Non-Existent User**: Log warning, redirect to list with info message
4. **Duplicate Email on Update**: Show validation error, allow retry
5. **Form Submission Timeout**: Display timeout message, offer retry option
6. **Invalid User ID**: Show 404 error page or redirect to user list

---

## Migration-Specific Notes

### From Struts 2 to Spring MVC

**Action → Controller Conversion**:
- `IndexAction.execute()` → `HomeController.home()`
- `UserAction.list()` → `UserController.listUsers(Model)`
- `UserAction.showForm()` → `UserController.showForm(@RequestParam Long id, Model)`
- `UserAction.edit()` → `UserController.editUser(@RequestParam Long id, Model)`
- `UserAction.save()` → `UserController.saveUser(@Valid User, BindingResult, RedirectAttributes)`
- `UserAction.delete()` → `UserController.deleteUser(@RequestParam Long id, RedirectAttributes)`

**View Migration**:
- Replace Struts tags (`s:form`, `s:textfield`, `s:iterator`) with Spring Form tags and JSTL
- Replace Tiles definitions with JSP includes for header, menu, footer
- Convert `s:actionMessage` to Spring flash attributes
- Convert `s:fielderror` to Spring form errors

**Service Layer**:
- Remove singleton pattern from `UserService`
- Add `@Service` annotation
- Inject via `@Autowired` in controllers
- Consider Spring Data JPA or JdbcTemplate instead of raw JDBC

**Configuration**:
- Replace `struts.xml` with Java-based Spring configuration (`@Configuration`, `@EnableWebMvc`)
- Update `web.xml` to use `DispatcherServlet` instead of Struts filter
- Remove `tiles.xml` completely

**Testing**:
- Upgrade JUnit 4 to JUnit 5
- Add Mockito for mocking dependencies
- Add Spring Test for `MockMvc` integration tests
- Target 80% code coverage

---

## Definition of Done

- [ ] All Struts dependencies removed from pom.xml
- [ ] Spring MVC dependencies added and configured
- [ ] Java 21 compatibility verified
- [ ] All controllers created and annotated correctly
- [ ] All views migrated to Spring Form tags and JSTL
- [ ] Service layer uses Spring dependency injection
- [ ] Database initialization works on startup
- [ ] All CRUD operations function correctly
- [ ] Form validation works with Jakarta annotations
- [ ] Unit tests written for services (80% coverage)
- [ ] Integration tests written for controllers (80% coverage)
- [ ] Build succeeds: `mvn clean compile`
- [ ] Tests pass: `mvn test`
- [ ] Package creates WAR: `mvn clean package`
- [ ] Application deploys and runs successfully
- [ ] All user stories pass acceptance criteria
- [ ] No critical or high-severity code quality issues
- [ ] Documentation updated (README, inline comments)

---

## Notes

This specification is derived from the reference Struts project analysis. The goal is complete feature parity with modern technology stack. Any ambiguities should be resolved by referring to the original Struts implementation behavior.

**Reference Documents**:
- Analysis: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-Analysis.md`
- File Reference: `springmvcnewapp/.github/SDDOutput/RefProject-Implementation-FileRef.json`
