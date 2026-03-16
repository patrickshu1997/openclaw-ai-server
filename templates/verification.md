# Verification Checklist

## Test Results

### Test Run: [Date]
**Commit**: [SHA]  
**Branch**: [Name]  
**Tester**: [Name/Automated/System]

#### Unit Tests
```
Status: [PASS/FAIL]
Run: [Date]
Results: [X passed, Y failed, Z skipped]
Coverage: [X%]
```

#### Integration Tests
```
Status: [PASS/FAIL]
Run: [Date]
Results: [X passed, Y failed]
```

#### E2E Tests
```
Status: [PASS/FAIL]
Run: [Date]
Results: [X passed, Y failed]
```

### Manual Verification

| Check | Status | Notes |
|-------|--------|-------|
| Feature X works | [✅/❌] | |
| Feature Y works | [✅/❌] | |
| UI renders correctly | [✅/❌] | |
| API responds correctly | [✅/❌] | |
| Performance acceptable | [✅/❌] | |

### Security Checks
- [ ] No secrets in code
- [ ] Dependencies scanned
- [ ] Access controls verified
- [ ] Input validation tested

### Performance Checks
- [ ] Load time < X seconds
- [ ] API response < X ms
- [ ] Memory usage < X MB

## Issues Found

| Severity | Issue | Status | Ticket |
|----------|-------|--------|--------|
| High/Med/Low | [Description] | [Open/Fixed] | [Link] |

## Sign-off

- [ ] Developer: [Name] [Date]
- [ ] QA: [Name] [Date] (if applicable)
- [ ] Product: [Name] [Date] (if applicable)

## Notes

[Any additional observations or context]
