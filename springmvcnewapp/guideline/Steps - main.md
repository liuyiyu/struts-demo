## STEP01 - Build Constitution

### What does this step do
- Reads and processes springmvcnewapp/guideline/GUIDELINE.md
- Establish architecture pattern for SpringMVC
- Define code conventions (naming, package structure)
- Configures testing requirement (80% coverage)
- Create a "constitution" that all other agents reference

### Input
-  Migration guideline and patterns: springmvcnewapp/guideline/GUIDELINE.md

### Output
- Project principles stored for agent context: springmvcnewapp/.specify/memory/constitution.md  

### Usage
call the 'speckit.constitution' agent in folder springmvcnewapp/.github/agents/speckit.consitution.agent.md

## STEP02 - Identify References

### What does this step do
- Only focus Index related Actions/Model/Service, JSPs for Index, footer, header, tiles, web.xml, Struts Config, POM
- Analyze the key flow, data model, web UI and of the project
- Save to "RefProject-Main-Implementation-Analysis.md"
- Identify key Struts based project files including files below
- Frontend files: jsp, jsp included, dependencies files
- Backend files: action, model, service
- Configurations: struts, web, tiles, security
- Export into a JSON format "RefProject-Main-Implementation-FileRef.md"

### Input
- Legacy Project: struts-demo/*; Description: Reference legacy project files for context

### Output
- Analysis Docuement; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-Analysis.md
- Implementation Ref; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-FileRef.md

### Usage
call the prompt 

## STEP03 - Create Specification

### What does this step do
- Convert the analysis into user stories
- Defines acceptant criteria in **Geiven/When/Then** format
- Docuements edgae cases and error scenarios

### Input 
- Analysis Docuement; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-Analysis.md
- Implementation Ref; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-FileRef.md

### Output
Specification; Location: springmvcnewapp/specs/main/specs.md; User stories with acceptance criteria

Call the 'speckit.specify' agent in folder springmvcnewapp/.github/agents/speckit.specify.agent.md

## STEP04 - Create Plan for Implementation

### What does this step do
- Create detailed implementation plan with phases
- Define technical context (dependencies, context)
- Document API contracts with backend service


Only focus on Struts foundation and Index related.

### Input
- Legacy project code location (reference only): struts-demo/
- New SpringMVC project location: springmvcnewapp/
- Analysis Docuement; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-Analysis.md
- Implementation Ref; Location: springmvcnewapp/specs/ref/main/RefProject-Main-Implementation-FileRef.md

### Output
Plan file: springmvcnewapp/specs/main/plan.md;

Call the 'speckit.plan' agent in folder springmvcnewapp/.github/agents/speckit.plan.agent.md

## STEP05 - Create Tasks for Implementation

### What does this step do
- Breaks plan into specific, actionable tasks
- Assigns task IDs and user story links
- Specifies exact file paths for each task
- Define dependencies between tasks

### Input
- Implementation plan: springmvcnewapp/specs/main/plan.md
- Specification: springmvcnewapp/specs/main/specs.md
- Constitution: springmvcnewapp/.specify/memory/constitution.md

### Output
- Task List: springmvcnewapp/specs/main/tasks.md

### Usage

call the 'speckit.tasks' in folder springmvcnewapp/.github/agents/speckit.tasks.agent.md

## STEP06 - Implement

### What does this step do
- Generate code accordingly

### Input
- Tasks List: springmvcnewapp/specs/main/tasks.md
- Implementation plan: springmvcnewapp/specs/main/plan.md
- Specification: springmvcnewapp/specs/main/specs.md
- Constitution: springmvcnewapp/.specify/memory/constitution.md
- Guideline: springmvcnewapp/guideline/GUIDELINE.md
- Legacy code: struts-demo/

### Output
- Backend: springmvcnewapp/src/main/java
- Frontend JSP: springmvcnewapp/src/main/webapp
- Test code: springmvcnewapp/src/test
- Updated task: springmvcnewapp/specs/main/tasks.md

### Usage
call the 'speckit.implement' in folder springmvcnewapp/.github/agents/speckit.implement.agent.md