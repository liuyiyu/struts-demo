# Code Migration Prompt Template: [Technology X] to [Technology Y]

## Migration Request

Migrate this codebase from [Technology X] to [Technology Y], focusing **exclusively** on code-level changes required for successful compilation.

## Scope

- ✅ Code modification to replace [X] dependencies with [Y] equivalents
- ✅ Configuration file updates necessary for compilation
- ✅ Dependency management changes (pom.xml, package.json, etc.)
- ❌ No infrastructure setup (assumed to be handled separately)
- ❌ No testing beyond compilation verification
- ❌ No deployment considerations

## Success Criteria

1. Codebase compiles successfully with [Technology Y]
2. All [Technology X] dependencies and imports are replaced
3. All migration tasks are tracked and completed

## Execution Process

1. Analyze the codebase to identify all [Technology X] usages
2. Create a `progress.md` file to track changes with checkmarks
3. Execute migration tasks systematically:
   - Update dependency management files
   - Replace API calls and imports
   - Update configuration files
4. Verify compilation after each step is REQUIRED
5. Mark tasks as completed: [ ] → [✓]
6. Continue until all tasks are complete and build succeeds

## Progress Tracking

Maintain a `progress.md` file with:
- [ ] Task description (with files modified)
- [ ] Verification step
- [ ] Completion status

## Build Verification

After each step you are REQUIRED to:
```
# Run appropriate build command for project type
# Report success/failure
```

Do not pause for confirmation between steps. Continue methodically until all [Technology X] code is replaced with [Technology Y] and the build compiles successfully.
