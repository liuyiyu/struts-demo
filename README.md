# GitHub Copilot Code Migration Only prompts

Expectations:
    
1. VSCode Insiders (until VSCode allows you to pick a model)
1. Agent mode
1. Claude 3.7 Sonnet

## Getting the project ready

Copy the following files into the project you are going to migrate:

1. EXECUTE_PROMPT.md
2. INITIAL_PROMPT_TEMPLATE.md
3. INITIAL_PROMPT.md

## Creating the prompt for execution

You will need to open INITIAL_PROMPT.md file and fill
in the placeholders.

To give you a couple of examples:

| Technology X (Source)  | Technology Y (Destination)   |
|------------------------|------------------------------|
| AWS S3                 | Azure Storage                |
| Plain-text credentials | Azure Key Vault              |
| JavaMail               | Azure Communication Services |
| Logging to local files | Logging to the console       |
| Local file usage       | Azure Files                  |
| LDAP authentication    | Entra ID                     |
| RabbitMQ               | Azure Service Bus            |

Add the entire Codebase as context by using 'Add Context...'

Once you have done that copy and paste the contents of the INITIAL_PROMPT.md file into Copilot and click the execute button

## Reviewing the created PROMPT.md file

Review the contents of the generated PROMPT.md file for any inaccuracies and address those when necessary.
Sometimes the created PROMPT.md will not resemble the structure of INTIAL_PROMPT_TEMPLATE.md. When that happens ask it to do the following: 'Please structure the PROMPT.md in the same layout as INITIAL_PROMPT_TEMPLATE.md'.

## Executing the prompt

Now restart GitHub Copilot (+ sign). Quit VSCode. And startup VSCode again. We want to make sure we have nothing of the planning stage in VSCode Copilot cache as we want Copilot to execute the generated prompt.

Add the entire Codebase as context by using 'Add Context...'

Now copy the content of the EXECUTE_PROMPT.md file into Copilot and click the execute button.

## During the execution

While Copilot is executing the prompt it will sometimes ask you for permission for certain actions. You should be able to just click 'Continue' but do review what it is asking for.

## At the end

You have now reached the end and Copilot Agent mode should have completed the task you set it out to do. 
