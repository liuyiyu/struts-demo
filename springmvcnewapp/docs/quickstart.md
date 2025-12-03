# Quick Start Guide

**Project**: Spring MVC Demo Application  
**Version**: 1.0  
**Last Updated**: December 3, 2025

---

## Prerequisites

Before you begin, ensure you have:

- **Java**: JDK 21 or higher
- **Maven**: Apache Maven 3.6+ 
- **Git**: For version control (optional)
- **IDE**: IntelliJ IDEA, Eclipse, or VS Code (optional)

**Verify Prerequisites:**
```bash
java -version    # Should show Java 21+
mvn -version     # Should show Maven 3.6+
```

---

## Quick Start (3 Steps)

### 1. Build the Project

```bash
cd springmvcnewapp
mvn clean package
```

**Expected Output:**
```
[INFO] BUILD SUCCESS
[INFO] Total time:  9.004 s
```

**Artifact Created:**
- `target/springmvcnewapp.war` (7.2 MB)

### 2. Run the Application

```bash
mvn jetty:run
```

**Expected Output:**
```
[INFO] Started ServerConnector@<address>{HTTP/1.1, (http/1.1)}{0.0.0.0:8080}
[INFO] Started @<time>ms
[INFO] Started Jetty Server
```

### 3. Access the Application

Open your browser and navigate to:

```
http://localhost:8080/springmvcnewapp/
```

**You should see:**
- Welcome page with "Spring MVC Demo Application" header
- Navigation menu on the left
- Feature showcase in the main content area
- Footer with copyright information

---

## Development Commands

### Build Only (No Tests)
```bash
mvn clean compile
```

### Run Tests Only
```bash
mvn test
```

### Run Tests with Coverage Report
```bash
mvn clean test jacoco:report
```
Then open: `target/site/jacoco/index.html`

### Package WAR Without Tests
```bash
mvn clean package -DskipTests
```

### Clean Build Artifacts
```bash
mvn clean
```

### Full Verification (Compile + Test + Package)
```bash
mvn clean verify
```

---

## Running the Application

### Method 1: Maven Jetty Plugin (Development)

**Start Server:**
```bash
mvn jetty:run
```

**Access:**
- URL: `http://localhost:8080/springmvcnewapp/`
- Context Path: `/springmvcnewapp`
- Port: `8080`

**Stop Server:**
- Press `Ctrl + C` in terminal

**Change Port (Optional):**

Edit `pom.xml`:
```xml
<configuration>
    <httpConnector>
        <port>9090</port>  <!-- Change to desired port -->
    </httpConnector>
</configuration>
```

### Method 2: External Servlet Container

**Supported Containers:**
- Apache Tomcat 9+ (Servlet 4.0+)
- Eclipse Jetty 11+ (Servlet 5.0+)
- WildFly 23+ (Jakarta EE 9+)

**Deploy Steps:**

1. Build WAR:
   ```bash
   mvn clean package
   ```

2. Copy WAR to container:
   ```bash
   # For Tomcat
   cp target/springmvcnewapp.war $TOMCAT_HOME/webapps/
   
   # For Jetty
   cp target/springmvcnewapp.war $JETTY_HOME/webapps/
   ```

3. Start container:
   ```bash
   # For Tomcat
   $TOMCAT_HOME/bin/catalina.sh run
   
   # For Jetty
   java -jar $JETTY_HOME/start.jar
   ```

4. Access:
   ```
   http://localhost:8080/springmvcnewapp/
   ```

---

## Project Structure

```
springmvcnewapp/
├── pom.xml                           # Maven configuration
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/newapp/
│   │   │       ├── config/
│   │   │       │   └── WebMvcConfig.java       # Spring MVC config
│   │   │       └── controller/
│   │   │           └── HomeController.java     # Home controller
│   │   ├── resources/
│   │   │   └── application.properties          # App config
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           ├── web.xml                     # Servlet config
│   │           ├── jsp/
│   │           │   ├── layout/
│   │           │   │   ├── base-layout.jsp     # Base template
│   │           │   │   ├── header.jsp          # Header component
│   │           │   │   ├── footer.jsp          # Footer component
│   │           │   │   └── menu.jsp            # Menu component
│   │           │   └── pages/
│   │           │       └── home.jsp            # Home page
│   │           └── tiles/
│   │               └── tiles.xml               # Tiles config
│   └── test/
│       └── java/
│           └── com/example/newapp/
│               └── controller/
│                   └── HomeControllerTest.java # Tests
├── docs/                                        # Documentation
│   ├── migration-progress.md
│   ├── code-review-checklist.md
│   └── quickstart.md (this file)
└── target/                                      # Build output
    └── springmvcnewapp.war                     # Deployable WAR
```

---

## Verification Steps

### 1. Homepage Loads
- Navigate to `http://localhost:8080/springmvcnewapp/`
- Verify page loads within 2 seconds
- Check for no errors in browser console (F12)

### 2. Layout Components
- **Header**: Should display "Spring MVC Demo Application"
- **Menu**: Should show "Home" navigation link
- **Content**: Should show welcome message and feature cards
- **Footer**: Should display copyright and framework links

### 3. Navigation
- Click "Home" link in menu
- Verify it navigates to home page
- Click framework links in footer (should open in new tabs)

### 4. Responsive Design
- Resize browser window
- Verify layout adapts at:
  - Desktop: ≥1200px width
  - Tablet: 768-1199px width
  - Mobile: <768px width
- Check no horizontal scrolling occurs

### 5. Browser Compatibility
Test in:
- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

---

## Configuration

### Application Properties

Edit `src/main/resources/application.properties`:

```properties
# Application settings (currently empty, ready for future config)

# Example future configurations:
# server.port=8080
# spring.mvc.view.prefix=/WEB-INF/jsp/
# spring.mvc.view.suffix=.jsp
# logging.level.com.example.newapp=DEBUG
```

### Jetty Configuration

Edit `pom.xml` Jetty plugin section:

```xml
<plugin>
    <groupId>org.eclipse.jetty</groupId>
    <artifactId>jetty-maven-plugin</artifactId>
    <version>11.0.15</version>
    <configuration>
        <httpConnector>
            <port>8080</port>              <!-- Change port -->
        </httpConnector>
        <webApp>
            <contextPath>/springmvcnewapp</contextPath>  <!-- Change context -->
        </webApp>
    </configuration>
</plugin>
```

### Tiles Configuration

Edit `src/main/webapp/WEB-INF/tiles/tiles.xml` to add new page definitions:

```xml
<definition name="newpage" extends="baseLayout">
    <put-attribute name="title" value="New Page - Spring MVC Demo"/>
    <put-attribute name="body" value="/WEB-INF/jsp/pages/newpage.jsp"/>
</definition>
```

---

## Troubleshooting

### Issue: Port 8080 Already in Use

**Error:**
```
Failed to bind to 0.0.0.0/0.0.0.0:8080: Address already in use
```

**Solutions:**

1. **Stop conflicting process:**
   ```bash
   # Windows
   netstat -ano | findstr :8080
   taskkill /PID <PID> /F
   
   # Linux/Mac
   lsof -ti:8080 | xargs kill -9
   ```

2. **Change Jetty port:**
   - Edit `pom.xml` Jetty plugin configuration
   - Change `<port>8080</port>` to `<port>9090</port>`

3. **Use different port temporarily:**
   ```bash
   mvn jetty:run -Djetty.http.port=9090
   ```

### Issue: Tests Fail

**Error:**
```
Tests run: 3, Failures: 1, Errors: 0, Skipped: 0
```

**Solutions:**

1. **Clean and rebuild:**
   ```bash
   mvn clean test
   ```

2. **Check Java version:**
   ```bash
   java -version  # Must be Java 21+
   ```

3. **Update dependencies:**
   ```bash
   mvn clean install -U
   ```

4. **Run individual test:**
   ```bash
   mvn test -Dtest=HomeControllerTest
   ```

### Issue: 404 Not Found

**Error:**
```
HTTP ERROR 404 Not Found
```

**Solutions:**

1. **Check context path:**
   - URL should include context: `http://localhost:8080/springmvcnewapp/`
   - Not: `http://localhost:8080/`

2. **Verify server started:**
   - Check console for "Started Jetty Server" message

3. **Check DispatcherServlet mapping:**
   - Verify `web.xml` servlet-mapping is `<url-pattern>/</url-pattern>`

4. **Verify controller mapping:**
   - Check `HomeController.java` has `@GetMapping(value = {"/", "/index"})`

### Issue: Tiles Definition Not Found

**Error:**
```
Could not resolve view with name 'home'
```

**Solutions:**

1. **Verify tiles.xml location:**
   - Must be: `src/main/webapp/WEB-INF/tiles/tiles.xml`

2. **Check TilesConfigurer path:**
   - In `WebMvcConfig.java`: `tilesConfigurer.setDefinitions("/WEB-INF/tiles/tiles.xml")`

3. **Verify definition name:**
   - Controller returns: `"home"`
   - tiles.xml has: `<definition name="home">`

4. **Rebuild project:**
   ```bash
   mvn clean package
   ```

### Issue: JSP Not Found

**Error:**
```
HTTP ERROR 404 Problem accessing /WEB-INF/jsp/pages/home.jsp
```

**Solutions:**

1. **Verify JSP location:**
   - Must be: `src/main/webapp/WEB-INF/jsp/pages/home.jsp`

2. **Check tiles.xml path:**
   - Should be: `body="/WEB-INF/jsp/pages/home.jsp"`

3. **Verify file was packaged:**
   ```bash
   jar tf target/springmvcnewapp.war | grep home.jsp
   ```

4. **Rebuild:**
   ```bash
   mvn clean package
   ```

### Issue: Compilation Errors

**Error:**
```
[ERROR] COMPILATION ERROR
```

**Solutions:**

1. **Check Java version:**
   ```bash
   mvn -version  # Maven should use Java 21
   echo $JAVA_HOME
   ```

2. **Set JAVA_HOME:**
   ```bash
   # Windows
   set JAVA_HOME=C:\Program Files\Java\jdk-21
   
   # Linux/Mac
   export JAVA_HOME=/usr/lib/jvm/java-21-openjdk
   ```

3. **Clean Maven repository:**
   ```bash
   mvn dependency:purge-local-repository
   mvn clean install
   ```

4. **Check pom.xml Java version:**
   ```xml
   <maven.compiler.source>21</maven.compiler.source>
   <maven.compiler.target>21</maven.compiler.target>
   ```

### Issue: OutOfMemoryError

**Error:**
```
java.lang.OutOfMemoryError: Java heap space
```

**Solution:**

Increase Maven memory:
```bash
# Windows
set MAVEN_OPTS=-Xmx1024m

# Linux/Mac
export MAVEN_OPTS="-Xmx1024m"

# Then run
mvn clean package
```

---

## Testing

### Run All Tests
```bash
mvn test
```

### Run Specific Test Class
```bash
mvn test -Dtest=HomeControllerTest
```

### Run Specific Test Method
```bash
mvn test -Dtest=HomeControllerTest#testRootPath_ReturnsHomeView
```

### Run Tests with Coverage
```bash
mvn clean test jacoco:report
```

**View Coverage Report:**
- Open: `target/site/jacoco/index.html`
- Check: HomeController should have 100% coverage

### Skip Tests (Not Recommended)
```bash
mvn clean package -DskipTests
```

---

## IDE Setup

### IntelliJ IDEA

1. **Import Project:**
   - File → Open → Select `springmvcnewapp` folder
   - IDEA will auto-detect Maven project

2. **Configure SDK:**
   - File → Project Structure → Project → SDK → Select Java 21

3. **Run Configuration:**
   - Run → Edit Configurations
   - Add → Maven
   - Command: `jetty:run`
   - Working Directory: `$PROJECT_DIR$`

4. **Run Tests:**
   - Right-click `HomeControllerTest.java`
   - Run 'HomeControllerTest'

### Eclipse

1. **Import Project:**
   - File → Import → Maven → Existing Maven Projects
   - Select `springmvcnewapp` folder

2. **Configure JDK:**
   - Project → Properties → Java Build Path → Libraries
   - Add Library → JRE System Library → Java 21

3. **Run Configuration:**
   - Run → Run Configurations
   - Maven Build → New
   - Goals: `jetty:run`

4. **Run Tests:**
   - Right-click `HomeControllerTest.java`
   - Run As → JUnit Test

### VS Code

1. **Open Folder:**
   - File → Open Folder → Select `springmvcnewapp`

2. **Install Extensions:**
   - Extension Pack for Java
   - Spring Boot Extension Pack

3. **Run with Tasks:**
   - Terminal → Run Task
   - `mvn: jetty:run`

4. **Debug Tests:**
   - Open `HomeControllerTest.java`
   - Click "Run" or "Debug" above test methods

---

## Next Steps

### For Developers

1. **Explore the Code:**
   - Read `HomeController.java` to understand controller structure
   - Review `WebMvcConfig.java` for Spring MVC configuration
   - Check JSP files in `src/main/webapp/WEB-INF/jsp/`

2. **Read Documentation:**
   - `docs/migration-progress.md` - Migration details
   - `docs/code-review-checklist.md` - Quality standards
   - `IMPLEMENTATION_SUMMARY.md` - Complete overview

3. **Extend Functionality:**
   - Add new controller for user management
   - Create additional JSP pages
   - Implement service layer

### For Testers

1. **Manual Testing:**
   - Follow verification steps above
   - Test in multiple browsers
   - Check responsive design

2. **Automated Testing:**
   - Review existing tests in `src/test/`
   - Add new test cases
   - Run coverage reports

### For DevOps

1. **CI/CD Setup:**
   - Add `mvn clean package` to build pipeline
   - Deploy WAR to Tomcat/Jetty
   - Configure automated testing

2. **Monitoring:**
   - Add logging framework (SLF4J + Logback)
   - Configure JMX for monitoring
   - Set up health checks

---

## Useful Links

- **Spring MVC Documentation**: https://spring.io/guides/gs/serving-web-content/
- **Apache Tiles**: https://tiles.apache.org/
- **JSTL Reference**: https://docs.oracle.com/javaee/5/jstl/1.1/docs/tlddocs/
- **Maven Documentation**: https://maven.apache.org/guides/
- **Jetty Plugin**: https://www.eclipse.org/jetty/documentation/jetty-11/programming-guide/index.html#jetty-maven-plugin

---

## Support

**For Issues:**
- Check troubleshooting section above
- Review logs in console output
- Check `target/surefire-reports/` for test failures

**For Questions:**
- Review `IMPLEMENTATION_SUMMARY.md`
- Check `docs/migration-progress.md`
- Refer to Spring MVC documentation

---

**Happy Coding! 🚀**

*This guide gets you started quickly with the Spring MVC Demo Application.*
