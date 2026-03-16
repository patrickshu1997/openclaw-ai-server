# OpenClaw AI Server

A complete multi-agent software delivery factory using OpenClaw, Codex, ChatGPT, and Obsidian.

## Overview

OpenClaw AI Server provides an end-to-end workflow for software development with AI agents:

- **6 Specialized Agents**: Planner, Coder, Reviewer, Tester, Documenter, Releaser
- **10 Verification Stages**: Comprehensive validation before delivery
- **12-Step Delivery Pipeline**: From repository creation to release
- **Obsidian Integration**: Persistent knowledge management
- **GitHub Integration**: Full repository and release management

## Quick Start

### Installation

```bash
# Clone this repository
git clone https://github.com/patrickshu1997/openclaw-ai-server.git
cd openclaw-ai-server

# Run installation script
./install.sh
```

### Create a New Project

```bash
# Start complete delivery
deliver-project start my-app "Build a REST API for task management"

# Or step by step
deliver-project step my-app 1   # Create repo
deliver-project step my-app 2   # Init structure
# ... continue through all 12 steps
```

## System Components

### Agents

| Agent | Engine | Responsibility |
|-------|--------|----------------|
| Planner | ChatGPT | Architecture, tasks, requirements |
| Coder | Codex | Implementation, tests |
| Reviewer | ChatGPT | Code review, quality |
| Tester | Shell/CI | Testing, verification |
| Documenter | ChatGPT/Codex | Documentation |
| Releaser | Shell/GitHub | Releases |

### Verification Stages

1. Syntax/Compile Check
2. Unit Tests
3. Integration Tests
4. Lint/Formatting
5. Type Checks
6. Security Scan
7. Docker Build
8. Smoke Test
9. Documentation
10. Manual Verification

### Directory Structure

```
~/ai-server/
├── workspace/          # Working directory
├── repos/              # Git repositories
├── knowledge/          # Knowledge base
├── obsidian-vault/     # Obsidian vault
├── logs/               # Execution logs
└── scripts/            # Automation scripts
```

## Commands

### Project Delivery
```bash
deliver-project start <project> "requirement"  # Start delivery
deliver-project step <project> <n>             # Execute step
deliver-project status <project>               # Check status
deliver-project checklist <project>            # Show checklist
```

### Obsidian Integration
```bash
obsidian-cli load <project>                    # Load project docs
obsidian-cli explain-architecture <project>    # View architecture
obsidian-cli show-api <project>                # View API docs
obsidian-cli sync-from-repo <project> <path>   # Sync to vault
```

### Verification
```bash
verify-stages <project>                        # Run all 10 stages
delivery-pipeline verify-completion <project>  # Check completion
```

## Documentation

- [Architecture](docs/architecture.md) - System design
- [Usage](docs/usage.md) - Detailed usage guide
- [Verification](docs/verification.md) - Validation policy
- [Workflow](workflow.md) - End-to-end pipeline
- [SKILL.md](SKILL.md) - Skill definition for OpenClaw

## Examples

See [examples/](examples/) for sample project workflows.

## Requirements

- macOS or Linux
- GitHub CLI (`gh`) authenticated
- Codex CLI installed and authenticated
- OpenClaw configured
- Docker (optional, for container builds)

## License

MIT
