# System Architecture

## Overview

OpenClaw AI Server is a multi-agent software delivery system that orchestrates 6 specialized agents to create, implement, test, document, and release software projects.

## System Components

### Orchestration Layer
- **OpenClaw**: Main orchestrator, routes tasks to agents
- **Scripts**: Automation glue (`deliver-project`, `verify-stages`, `obsidian-cli`, etc.)
- **State Tracking**: Pipeline state in `logs/pipelines/`

### Agent Layer
| Agent | Engine | Input | Output |
|-------|--------|-------|--------|
| Planner | ChatGPT | User requirement | architecture.md, tasks.md |
| Coder | Codex | architecture.md, tasks.md | Code, tests, api.md |
| Reviewer | ChatGPT | Code changes | review.md |
| Tester | Shell/Docker/CI | Code, tests | verification.md |
| Documenter | ChatGPT/Codex | Code, tests | README, usage.md, deployment.md |
| Releaser | Shell/GitHub CLI | All artifacts | GitHub release |

### Knowledge Layer
- **Obsidian Vault**: Persistent documentation (`obsidian-vault/Projects/`)
- **Templates**: Document templates (`templates/`)
- **Knowledge Base**: System documentation (`knowledge/`)

### Storage Layer
- **Repositories**: Git repos (`repos/`)
- **Workspace**: Active work (`workspace/`)
- **Logs**: Execution logs (`logs/`)

## Data Flow

```
User Request
    ↓
[Planner Agent] → architecture.md + tasks.md
    ↓
[Coder Agent] → Source code + Tests
    ↓
[Reviewer Agent] → review.md
    ↓
[Tester Agent] → verification.md
    ↓
[Documenter Agent] → Complete documentation
    ↓
[Releaser Agent] → GitHub Release
    ↓
Delivered Product
```

## Integration Points

### GitHub
- Repository creation
- Pull requests
- Releases
- Issues (optional)

### Codex
- Code generation
- Test generation
- Refactoring

### Obsidian
- Documentation storage
- Knowledge persistence
- Cross-project access

### Docker
- Build validation
- Containerization
- Deployment packaging

## Security Model

### Agent Boundaries
- Planner: Read/Write docs only
- Coder: Read docs, Write code
- Reviewer: Read-only review
- Tester: Read code, Run tests
- Documenter: Read code, Write docs
- Releaser: Read artifacts, Publish

### Verification Gates
- 10-stage verification must pass
- No release without sign-offs
- All checks documented

## Scalability

### Parallel Execution
- Multiple projects can be in different phases
- Agents can work on different projects
- Shared context through Obsidian vault

### Resource Management
- Projects isolated by directory
- Git branches for features
- State tracking per project
