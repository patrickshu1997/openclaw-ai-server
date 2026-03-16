# Verification Policy

## Required Verification Stages (10)

A project MUST pass all 10 stages before delivery.

### Stage 1: Syntax / Compile Check
- Code parses without errors
- Project compiles successfully
- Dependencies resolved

### Stage 2: Unit Tests
- All unit tests pass
- Coverage ≥ 80%
- No test failures

### Stage 3: Integration Tests
- Component integration works
- API endpoints respond
- External services mocked

### Stage 4: Lint / Formatting
- No lint errors
- Consistent style
- Formatting rules followed

### Stage 5: Type Checks
- No type errors
- All functions typed
- Interface contracts satisfied

### Stage 6: Security Scan
- No known vulnerabilities
- No hardcoded secrets
- Input validation present

### Stage 7: Docker Build
- Dockerfile builds
- Image size reasonable
- Best practices followed

### Stage 8: Smoke Run
- Application starts
- Health check passes
- Basic functions work

### Stage 9: Documentation
- README.md complete
- usage.md present
- deployment.md present

### Stage 10: Manual Verification
- Code review completed
- Acceptance criteria met
- Sign-offs obtained

## Failure Handling

If ANY stage fails:
1. STOP - Do not proceed
2. Document exact error
3. Return to appropriate agent
4. Fix and re-verify
5. Continue only when all pass

## Verification Command

```bash
verify-stages my-app
```

Generates: `docs/verification.md`

## Release Gate

**NO RELEASE IF**:
- Any stage failed
- verification.md incomplete
- Security scan failed
- Smoke test failed

**RELEASE APPROVED IF**:
- All 10 stages passed
- All documentation complete
- Manual sign-off (if required)
