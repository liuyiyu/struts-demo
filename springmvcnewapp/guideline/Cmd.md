(Consitution)
           
### Input -  Migration guideline and patterns: springmvcnewapp/guideline/GUIDELINE.md  ### Output - Project principles stored for agent context: springmvcnewapp/.specify/memory/constitution.md  ### Usage call the 'speckit.constitution' agent in folder springmvcnewapp/.github/agents/speckit.consitution.agent.md"

(Identity)

### What does this step do - Analyze the key flow, data model, web UI and of the project - Save to 'RefProject-Implementation-Analysis.md' - Identify key Struts based project files including files below - Frontend files: jsp, jsp included, dependencies files - Backend files: action, model, service - Configurations: struts, web, tiles, security - Export into a JSON format 'RefProject-Implementation-FileRef.md' ### Input - Legacy Project: struts-demo/*; Description: Reference legacy project files for context ### Output - Analysis Docuement; Location: springmvcnewapp/.github/SDDOutput/RefProject-Implementation-Analysis.md - Implementation Ref; Location: springmvcnewapp/.github/SDDOutput/RefProject-Implementation-FileRef.md

(Specify)
### Input - Analysis Docuement; Location: springmvcnewapp/.github/SDDOutput/RefProject-Implementation-Analysis.md - Implementation Ref; Location: springmvcnewapp/.github/SDDOutput/RefProject-Implementation-FileRef.md ### Output Specification; Location: springmvcnewapp/specs/specs.md; User stories with acceptance criteria Call the 'speckit.specify' agent at folder 'springmvcnewapp/.github/agents/speckit.specify.agent.md'

(plan)

- Legacy project code location (reference only): struts-demo/ - New SpringMVC project location: springmvcnewapp/ Call the 'speckit.plan' agent at folder 'springmvcnewapp/.github/agents/speckit.plan.agent.md 


(task)
### Input - Implementation plan: springmvcnewapp/specs/main/plan.md - Specification: springmvcnewapp/specs/specs.md - Constitution: springmvcnewapp/.specify/memory/constitution.md ### Output - Task List: springmvcnewapp/specs/main/tasks.md ### Usage call the 'speckit.tasks' agent at folder 'springmvcnewapp/.github/agents/speckit.tasks.agent.md'

(impl)

### Input - Tasks List: springmvcnewapp/specs/main/tasks.md - Implementation plan: springmvcnewapp/specs/main/plan.md - Specification: springmvcnewapp/specs/specs.md - Constitution: springmvcnewapp/.specify/memory/constitution.md - Guideline: springmvcnewapp/guideline/GUIDELINE.md - Legacy code: struts-demo/ ### Output - Backend: springmvcnewapp/src/main/java - Frontend JSP: springmvcnewapp/src/main/webapp - Test code: springmvcnewapp/src/test - Updated task: springmvcnewapp/specs/tasks.md ### Usage call the 'speckit.implement' at folder 'springmvcnewapp/.github/agents/speckit.implement.agent.md'

copilot -p ... --allow-all-tools