# Quick Start Guide: Spring MVC User Management

**Feature**: Struts to Spring MVC Migration  
**Date**: 2025-12-03

---

## Overview

This guide provides step-by-step instructions to build, run, and test the Spring MVC user management application migrated from Apache Struts 2.

---

## Prerequisites

- **Java 21** (JDK 21 or later)
- **Maven 3.8+**
- **Git** (optional, for version control)
- **IDE** (IntelliJ IDEA, Eclipse, or VS Code with Java extensions)
- **Web Browser** (Chrome, Firefox, Edge)

---

## Project Setup

### 1. Verify Java Version

```bash
java -version
```

Expected output:
```
java version "21.0.x"
```

### 2. Navigate to Project Directory

```bash
cd springmvcnewapp
```

---

## Build the Application

### Compile Source Code

```bash
mvn clean compile
```

**Success Criteria**: Build completes without errors

**Expected Output**:
```
[INFO] BUILD SUCCESS
[INFO] Total time: X.XXX s
```

### Run Tests

```bash
mvn test
```

**Success Criteria**: All tests pass, 80%+ code coverage

**Expected Output**:
```
Tests run: X, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
```

### Package as WAR

```bash
mvn clean package
```

**Success Criteria**: WAR file created in `target/` directory

**Expected Output**:
```
[INFO] Building war: target/springmvcnewapp-1.0-SNAPSHOT.war
[INFO] BUILD SUCCESS
```

---

## Run the Application

### Option 1: Using Maven Jetty Plugin (Recommended for Development)

```bash
mvn jetty:run
```

**Expected Output**:
```
[INFO] Started Jetty Server
[INFO] Started ServerConnector@xxxxx{HTTP/1.1, (http/1.1)}{0.0.0.0:8080}
```

**Access Application**:
```
http://localhost:8080
```

**Stop Server**: Press `Ctrl+C` in terminal

---

### Option 2: Deploy to Tomcat

1. Build WAR file: `mvn clean package`
2. Copy WAR to Tomcat webapps directory:
   ```bash
   cp target/springmvcnewapp-1.0-SNAPSHOT.war /path/to/tomcat/webapps/
   ```
3. Start Tomcat:
   ```bash
   /path/to/tomcat/bin/catalina.sh run
   ```
4. Access application:
   ```
   http://localhost:8080/springmvcnewapp-1.0-SNAPSHOT
   ```

---

## Application Features

### Home Page

**URL**: `http://localhost:8080/` or `http://localhost:8080/home`

**Content**:
- Application title: "Spring MVC Demo Application"
- Feature description
- Quick links to "View Users" and "Add New User"
- Database information (H2 In-Memory)

---

### User List

**URL**: `http://localhost:8080/user-list`

**Features**:
- Display all users in table format
- Columns: ID, First Name, Last Name, Email, Phone, Actions
- "Add New User" button at top
- "Edit" and "Delete" buttons for each user
- Success/error messages (flash scope)

**Initial Data**: 3 sample users pre-loaded
- John Doe (john.doe@example.com)
- Jane Smith (jane.smith@example.com)
- Mike Johnson (mike.johnson@example.com)

---

### Add New User

**URL**: `http://localhost:8080/user-form`

**Form Fields**:
- First Name* (required)
- Last Name* (required)
- Email* (required, must be valid email format, unique)
- Phone (optional)

**Actions**:
- **Save User**: Submit form (validates and creates user)
- **Cancel**: Return to user list without saving

**Validation**:
- Required field errors display next to fields
- Email format validated
- Email uniqueness enforced

---

### Edit User

**URL**: `http://localhost:8080/user-form?id=1`

**Features**:
- Form pre-filled with user data
- Same validation as create
- Email uniqueness check excludes current user
- "Save User" updates existing record

**Example**: Edit user ID 1
```
http://localhost:8080/user-form?id=1
```

---

### Delete User

**Action**: Click "Delete" button on user list

**Behavior**:
- JavaScript confirmation dialog: "Are you sure you want to delete this user?"
- If confirmed, user deleted and list refreshed
- Success message: "User deleted successfully"

---

## Testing the Application

### Manual Test Scenarios

#### Scenario 1: Create New User

1. Navigate to `http://localhost:8080/user-list`
2. Click "Add New User"
3. Fill form:
   - First Name: Alice
   - Last Name: Williams
   - Email: alice@example.com
   - Phone: 555-0104
4. Click "Save User"
5. **Verify**: User list shows 4 users including Alice
6. **Verify**: Success message "User saved successfully" displayed

---

#### Scenario 2: Validation Error

1. Navigate to `http://localhost:8080/user-form`
2. Leave "Last Name" blank
3. Enter invalid email: "not-an-email"
4. Click "Save User"
5. **Verify**: Error messages displayed:
   - "Last name is required"
   - "Invalid email format"
6. **Verify**: Form data preserved (first name still filled)

---

#### Scenario 3: Edit User

1. Navigate to `http://localhost:8080/user-list`
2. Click "Edit" for "John Doe"
3. Change phone to "555-9999"
4. Click "Save User"
5. **Verify**: User list shows updated phone
6. **Verify**: Success message "User updated successfully"

---

#### Scenario 4: Delete User

1. Navigate to `http://localhost:8080/user-list`
2. Click "Delete" for "Jane Smith"
3. Confirm deletion in dialog
4. **Verify**: User list shows 2 users (Jane removed)
5. **Verify**: Success message "User deleted successfully"

---

#### Scenario 5: Duplicate Email

1. Create new user with email "john.doe@example.com" (already exists)
2. Submit form
3. **Verify**: Error message "Email already exists"
4. **Verify**: User not created

---

### Automated Tests

Run all tests:
```bash
mvn test
```

**Test Classes**:
- `UserServiceTest`: Unit tests for service layer (Mockito)
- `UserControllerTest`: Integration tests for controllers (MockMvc)
- `UserTest`: Validation tests for User model

**Coverage Report**:
```bash
mvn clean test jacoco:report
```

View report: `target/site/jacoco/index.html`

---

## Database Access

### H2 Console (If Enabled)

**URL**: `http://localhost:8080/h2-console`

**Connection Settings**:
- JDBC URL: `jdbc:h2:mem:testdb`
- Username: `sa`
- Password: *(leave blank)*

**Query Users**:
```sql
SELECT * FROM users;
```

**Note**: Data is in-memory and resets on application restart.

---

## Project Structure

```
springmvcnewapp/
├── src/
│   ├── main/
│   │   ├── java/com/example/newapp/
│   │   │   ├── config/              # Spring configuration
│   │   │   ├── controller/          # Controllers
│   │   │   ├── model/               # User entity
│   │   │   └── service/             # Business logic
│   │   ├── resources/
│   │   │   ├── application.properties
│   │   │   ├── schema.sql           # Database schema
│   │   │   └── data.sql             # Seed data
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           ├── web.xml          # Servlet config
│   │           └── jsp/             # JSP views
│   └── test/
│       └── java/                    # Unit & integration tests
└── pom.xml                          # Maven dependencies
```

---

## Configuration Files

### application.properties

```properties
# H2 Database
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=

# Initialize database
spring.sql.init.mode=always
spring.sql.init.schema-locations=classpath:schema.sql
spring.sql.init.data-locations=classpath:data.sql

# H2 Console (optional)
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console
```

### web.xml

```xml
<servlet>
    <servlet-name>dispatcher</servlet-name>
    <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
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

---

## Troubleshooting

### Build Fails with "Java version not supported"

**Solution**: Verify Java 21 is installed and `JAVA_HOME` is set correctly.

```bash
export JAVA_HOME=/path/to/jdk-21
mvn clean compile
```

---

### Port 8080 Already in Use

**Solution**: Change Jetty port in pom.xml:

```xml
<plugin>
    <groupId>org.eclipse.jetty</groupId>
    <artifactId>jetty-maven-plugin</artifactId>
    <configuration>
        <httpConnector>
            <port>9090</port>
        </httpConnector>
    </configuration>
</plugin>
```

Run: `mvn jetty:run`, access at `http://localhost:9090`

---

### Database Schema Not Created

**Solution**: Ensure `schema.sql` and `data.sql` are in `src/main/resources/` and `spring.sql.init.mode=always` is set.

---

### JSP Pages Not Found (404 Error)

**Solution**: Verify JSP files are in `src/main/webapp/WEB-INF/jsp/` and view resolver prefix/suffix are correct:

```java
resolver.setPrefix("/WEB-INF/jsp/");
resolver.setSuffix(".jsp");
```

---

## Next Steps

1. **Explore Legacy Code**: Review reference Struts project in `struts-demo/` folder
2. **Extend Features**: Add pagination, search, or user roles
3. **Migrate More Pages**: Apply same pattern to other legacy Struts modules
4. **Deploy to Production**: Configure external database (PostgreSQL, MySQL)
5. **Add Security**: Integrate Spring Security for authentication

---

## Support & References

- **Spring MVC Documentation**: https://docs.spring.io/spring-framework/reference/web/webmvc.html
- **Jakarta Validation**: https://jakarta.ee/specifications/bean-validation/3.0/
- **Maven Repository**: https://mvnrepository.com/
- **H2 Database**: https://www.h2database.com/

---

**Quick Start Status**: ✅ **COMPLETE** - All setup and testing instructions provided.
