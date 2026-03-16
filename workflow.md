# End-to-End Delivery Workflow

## Overview

This document describes the complete 12-step delivery workflow from user requirement to shipped product.

## The 12 Steps

### Step 1: Create GitHub Repository
**Actor**: deliver-project script  
**Action**: Create public repository on GitHub  
**Output**: github.com/patrickshu1997/{project}  
**Command**: `deliver-project step <project> 1`

### Step 2: Initialize Project Structure
**Actor**: deliver-project script  
**Action**: Create standard directories and files  
**Creates**:
- src/ - Source code
- tests/ - Test files
- docs/ - Documentation
- Dockerfile - Container config
- README.md - Project overview
- AGENTS.md - Agent guidelines  
**Command**: `deliver-project step <project> 2`

### Step 3: Generate Documentation
**Actor**: Planner Agent (ChatGPT)  
**Input**: User requirement  
**Writes**:
- docs/architecture.md - System design
- docs/tasks.md - Work breakdown  
**Command**: `deliver-project step <project> 3`  
**Note**: Requires human/AI input to write actual content

### Step 4: Implement Code
**Actor**: Coder Agent (Codex)  
**Input**: architecture.md, tasks.md  
**Output**: Working code in src/  
**Command**: `deliver-project step <project> 4`  
**Example**:
```bash
cd repos/{project}
codex exec -s workspace-write "Implement features from tasks.md"
```

### Step 5: Write Tests
**Actor**: Coder Agent (Codex)  
**Output**: Tests in tests/  
**Command**: `deliver-project step <project> 5`

### Step 6: Run Verification
**Actor**: Tester Agent (Shell/CI)  
**Runs**: All 10 verification stages  
**Output**: docs/verification.md  
**Command**: `deliver-project step <project> 6`  
**Or**: `verify-stages {project}`

### Step 7: Update Documentation
**Actor**: Documenter Agent (ChatGPT/Codex)  
**Updates**:
- README.md
- docs/usage.md
- docs/deployment.md
- docs/api.md  
**Command**: `deliver-project step <project> 7`

### Step 8: Create Pull Request
**Actor**: deliver-project script  
**Action**: Commit, push, create PR  
**Output**: GitHub PR with checklist  
**Command**: `deliver-project step <project> 8`

### Step 9: Review
**Actor**: Reviewer Agent (ChatGPT)  
**Input**: PR changes  
**Output**: docs/review.md  
**Command**: `deliver-project step <project> 9`

### Step 10: Merge
**Actor**: deliver-project script  
**Action**: Merge PR to main  
**Command**: `deliver-project step <project> 10`

### Step 11: Create Release
**Actor**: Releaser Agent (Shell/GitHub)  
**Output**: GitHub release v0.1.0  
**Command**: `deliver-project step <project> 11`

### Step 12: Delivery Summary
**Actor**: deliver-project script  
**Output**: Complete delivery report  
**Command**: `deliver-project step <project> 12`

## Workflow Diagram

```
User
 │
 │ Requirement
 ▼
┌─────────────────┐
│ Step 1-2: Setup │── GitHub Repo + Structure ──
└─────────────────┘                          │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 3: Planner │─────────────→│ architecture.md  │
│   (ChatGPT)     │              │ tasks.md         │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 4-5: Coder │─────────────→│ Implementation   │
│   (Codex)       │              │ Tests            │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 6: Tester  │─────────────→│ verification.md  │
│   (Shell/CI)    │              │ (10 stages)      │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 7: Docs    │─────────────→│ Complete docs    │
│   (ChatGPT)     │              └──────────────────┘
└─────────────────┘                          │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 8-10: PR   │─────────────→│ Merged to main   │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 11: Release│─────────────→│ GitHub Release   │
│   (GitHub CLI)  │              │ v0.1.0           │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
┌─────────────────┐              ┌──────────────────┐
│ Step 12: Summary│─────────────→│ Delivery Report  │
└─────────────────┘              └──────────────────┘
                                             │
                                             ▼
                                          User
                                   (Working Product)
```

## Agent Handoffs

### Handoff 1: Planner → Coder
**Documents**: architecture.md, tasks.md  
**Trigger**: Planning complete

### Handoff 2: Coder → Tester
**Documents**: Code, tests, api.md  
**Trigger**: Implementation complete

### Handoff 3: Tester → Documenter
**Documents**: verification.md  
**Trigger**: All tests pass

### Handoff 4: Documenter → Releaser
**Documents**: All docs complete  
**Trigger**: Documentation complete

## Completion Criteria

All must be satisfied:

- ✅ Repository exists on GitHub
- ✅ README is usable
- ✅ Docs are complete
- ✅ Tests pass (verification.md)
- ✅ Docker build passes
- ✅ Usage instructions present
- ✅ Deployment instructions present
- ✅ Release artifact exists

## Failure Handling

If any step fails:

1. **STOP** - Do not proceed
2. **Document** - Record in step log
3. **Return** - Assign to appropriate agent
4. **Fix** - Address the issue
5. **Re-run** - Execute step again
6. **Continue** - Only on success

## Automation

Most steps are automated via:
- `deliver-project` script
- `verify-stages` script
- `obsidian-cli` sync

Human/AI input required at:
- Step 3: Architecture design
- Step 4-5: Code implementation
- Step 7: Documentation refinement
- Step 9: Code review
