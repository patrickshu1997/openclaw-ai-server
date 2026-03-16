---
name: openclaw-ai-server
description: |
  A complete multi-agent software delivery factory. Creates, implements, 
  validates, and delivers software projects from requirements to release.
  
  Use this skill when you need to:
  - Create a new software project from scratch
  - Deliver a complete working application
  - Set up proper documentation and tests
  - Follow best practices for AI-assisted development
  
  Not for: Simple one-off scripts, existing project modifications, 
  or tasks not requiring full delivery pipeline.

metadata:
  version: "1.0.0"
  author: "OpenClaw AI Server"
  requires:
    tools:
      - gh
      - codex
      - git
      - docker
    config:
      - github_authenticated
      - codex_authenticated
      - obsidian_vault_path

---

# OpenClaw AI Server Skill

## Purpose

This skill provides a complete end-to-end workflow for software delivery using multiple AI agents:

1. **Planner Agent** (ChatGPT) - Designs architecture and plans work
2. **Coder Agent** (Codex) - Implements features and writes tests
3. **Reviewer Agent** (ChatGPT) - Reviews code quality
4. **Tester Agent** (Shell/CI) - Runs comprehensive tests
5. **Documenter Agent** (ChatGPT/Codex) - Maintains documentation
6. **Releaser Agent** (Shell/GitHub) - Creates releases

## Capabilities

### Project Creation
- Create GitHub repositories
- Initialize project structure
- Generate documentation templates
- Set up development environment

### Implementation
- Multi-agent coding workflow
- Test-driven development
- Code review process
- Continuous verification

### Delivery
- 10-stage verification pipeline
- Automated testing
- Documentation completeness
- GitHub release creation

## Workflow

### Phase 1: Planning
```
User Requirement → Planner Agent → architecture.md + tasks.md
```

### Phase 2: Implementation
```
architecture.md + tasks.md → Coder Agent → Code + Tests
```

### Phase 3: Verification
```
Code + Tests → Tester Agent → verification.md (10 stages)
```

### Phase 4: Delivery
```
verification.md → Releaser Agent → GitHub Release
```

## Usage

### Quick Start

```bash
# Start complete delivery
deliver-project start my-app "Build a REST API for task management"

# Follow the 12-step process
# 1. Create repo → 2. Init structure → 3. Generate docs
# 4. Implement → 5. Write tests → 6. Verify
# 7. Update docs → 8. Create PR → 9. Review
# 10. Merge → 11. Release → 12. Summary
```

### Step-by-Step

```bash
# Initialize
deliver-project init my-app

# Planning (requires human/planner input)
deliver-project step my-app 3
# → Write architecture.md and tasks.md

# Implementation (requires coder input)
deliver-project step my-app 4
# → Implement using: codex exec -s workspace-write "..."

# Verification (automated)
deliver-project step my-app 6

# Continue through all steps...
```

## Commands Reference

| Command | Purpose |
|---------|---------|
| `deliver-project start <p> "<req>"` | Start full delivery |
| `deliver-project step <p> <n>` | Execute step n |
| `verify-stages <p>` | Run 10 verification stages |
| `obsidian-cli load <p>` | Load project docs |

## Verification Stages

All 10 stages must pass:

1. ✅ Syntax/Compile
2. ✅ Unit Tests
3. ✅ Integration Tests
4. ✅ Lint/Format
5. ✅ Type Checks
6. ✅ Security Scan
7. ✅ Docker Build
8. ✅ Smoke Test
9. ✅ Documentation
10. ✅ Manual Verification

## Configuration

See `agent-config.yaml` for agent configuration.

## Examples

See `examples/` directory for sample workflows.

## Notes

- Each agent writes outputs to shared documents
- Downstream agents read upstream outputs
- No release if any verification fails
- All documentation must be complete
