# Drone CI Pipeline Documentation

## Overview

This document describes the CI/CD pipeline configuration for the sample application using Drone CI.

## Pipeline Structure

The pipeline `enhanced-ci-pipeline` (defined in `.drone.yml`) consists of the following steps:

1. code-checkout: Verifies code checkout completion
2. install-dependencies: Installs Node.js dependencies (depends_on: code-checkout)
3. code-quality-check: Performs code quality validation (depends_on: install-dependencies)
4. build-application: Builds the application (depends_on: code-quality-check)
5. run-unit-tests: Executes unit tests (depends_on: build-application)
6. security-scan: Runs security checks (depends_on: code-quality-check)
7. generate-artifacts: Creates deployment artifacts (depends_on: run-unit-tests, security-scan)
8. deployment-notification: Provides pipeline summary (depends_on: generate-artifacts)

## Pipeline Triggers

The pipeline is triggered on:
- Push events to main, master, or develop branches
- Pull request events

## Environment Variables

- NODE_ENV: Set to development
- APP_NAME: Application name identifier

## Step Dependencies

The diagram below matches the `depends_on` fields declared in `.drone.yml` exactly.
`build-application` and `security-scan` both depend on `code-quality-check` and run
in parallel; `generate-artifacts` waits for both `run-unit-tests` and `security-scan`.
code-checkout | install-dependencies | code-quality-check | +----------------------+ | | build-application security-scan | | run-unit-tests | | | +----------+-----------+ | generate-artifacts | deployment-notification


## Best Practices Implemented

1. Parallel execution: build-application and security-scan run concurrently after code-quality-check
2. Dependency management: explicit depends_on fields control execution order
3. Error handling: proper exit codes from npm test and simulation script
4. Artifact generation: build artifacts packaged for deployment
5. Security scanning: basic checks for sensitive files
6. Comprehensive logging: descriptive echo statements at every step

## Troubleshooting

### Common Issues

1. Docker connectivity issues
   - Solution: Ensure Docker daemon is running
   - Command: sudo systemctl start docker

2. Port conflicts
   - Solution: Check port 8080 availability
   - Command: netstat -tuln | grep 8080

3. Pipeline syntax errors
   - Solution: Validate YAML syntax
   - Command: drone lint .drone.yml

### Monitoring

Use troubleshoot-pipeline.sh to diagnose service, file, and connectivity issues before
pushing changes that trigger the pipeline.

## Maintenance

### Regular Tasks

1. Update Docker images to latest stable versions
2. Review and update dependencies
3. Monitor pipeline performance and execution time
4. Update security scanning steps as the project grows

### Version Control

- Tag releases with semantic versioning (see v1.0.0 tag created in Task 3)
- Use feature branches for pipeline changes
- Document all pipeline modifications in commit messages

## Security Considerations

1. Use `from_secret` for sensitive data, never commit real credentials
2. Generate secret values with: echo -n "real-value" | base64, or register secrets
   directly with the Drone server using `drone secret add`
3. Implement security scanning steps (see security-scan)
4. Limit pipeline and runner permissions to what is required
