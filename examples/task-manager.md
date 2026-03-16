# Example Project: Task Manager

This example demonstrates the complete OpenClaw AI Server workflow.

## Scenario

User wants to build a simple task management CLI application.

## Workflow Execution

### Step 1: Initialize
```bash
deliver-project start task-manager "Build a CLI task manager with Python"
```

### Step 2: Planning
```bash
# After deliver-project step 3, edit:
# obsidian-vault/Projects/task-manager/architecture.md
```

**architecture.md**:
```markdown
# Task Manager Architecture

## Overview
CLI tool for managing daily tasks.

## Components
- CLI interface (argparse)
- Task storage (JSON file)
- Task operations (add, list, complete, delete)

## Data Model
- id: string
- title: string
- completed: boolean
- created_at: datetime
```

**tasks.md**:
```markdown
# Tasks

## To Do
- [ ] Implement CLI argument parsing
- [ ] Implement add task
- [ ] Implement list tasks
- [ ] Implement complete task
- [ ] Implement delete task
- [ ] Write tests
```

### Step 3: Implementation
```bash
cd repos/task-manager
codex exec -s workspace-write "Implement all features from tasks.md"
```

### Step 4: Testing
```bash
verify-stages task-manager
```

### Step 5: Documentation
Update README.md, usage.md, deployment.md.

### Step 6: Release
```bash
deliver-project step task-manager 11
deliver-project complete task-manager
```

## Result

- ✅ GitHub repo: github.com/patrickshu1997/task-manager
- ✅ Working CLI tool
- ✅ Tests pass
- ✅ Documentation complete
- ✅ v0.1.0 released

## Files Generated

```
task-manager/
├── src/
│   ├── __init__.py
│   └── main.py
├── tests/
│   ├── __init__.py
│   └── test_main.py
├── docs/
│   ├── architecture.md
│   ├── tasks.md
│   ├── usage.md
│   ├── deployment.md
│   └── verification.md
├── Dockerfile
├── README.md
├── AGENTS.md
└── .github/
    └── workflows/
        └── ci.yml
```
