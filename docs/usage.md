# Usage Guide

## Installation

### Prerequisites
- macOS or Linux
- GitHub CLI (`gh`) installed and authenticated
- Codex CLI installed and authenticated
- Docker (optional, for container builds)

### Quick Install
```bash
git clone https://github.com/patrickshu1997/openclaw-ai-server.git
cd openclaw-ai-server
./install.sh
```

This will:
1. Create `~/ai-server/` directory structure
2. Install scripts to `~/ai-server/scripts/`
3. Set up Obsidian vault
4. Configure paths

## Quick Start

### Create Your First Project
```bash
# Start full delivery
deliver-project start my-app "Build a todo list app with React"

# This initiates all 12 steps
# You'll be prompted at each human/AI interaction point
```

### Step-by-Step Approach
```bash
# 1. Initialize
deliver-project init my-app

# 2. Create GitHub repo
deliver-project step my-app 1

# 3. Set up structure
deliver-project step my-app 2

# 4. Generate docs (requires planner input)
deliver-project step my-app 3
# → Edit obsidian-vault/Projects/my-app/architecture.md
# → Edit obsidian-vault/Projects/my-app/tasks.md

# 5. Implement (requires coder input)
deliver-project step my-app 4
# → cd repos/my-app
# → codex exec -s workspace-write "Implement from tasks.md"

# 6. Write tests
deliver-project step my-app 5

# 7. Verify (automated)
deliver-project step my-app 6

# 8. Update docs
deliver-project step my-app 7

# 9. Create PR
deliver-project step my-app 8

# 10. Review
deliver-project step my-app 9

# 11. Merge
deliver-project step my-app 10

# 12. Release
deliver-project step my-app 11

# Complete
deliver-project step my-app 12
```

## Common Commands

### Project Management
```bash
# List all projects
deliver-project list

# Check project status
deliver-project status my-app

# Show delivery checklist
deliver-project checklist my-app
```

### Documentation
```bash
# Load project in Obsidian
obsidian-cli load my-app

# View architecture
obsidian-cli explain-architecture my-app

# View API docs
obsidian-cli show-api my-app

# Sync repo to vault
obsidian-cli sync-from-repo my-app ~/ai-server/repos/my-app

# Sync vault to repo
obsidian-cli sync-to-repo my-app ~/ai-server/repos/my-app
```

### Verification
```bash
# Run all 10 verification stages
verify-stages my-app

# Check verification status
obsidian-cli show-verification my-app

# Verify completion criteria
delivery-pipeline verify-completion my-app
```

### Multi-Agent Workflow
```bash
# Check pipeline status
delivery-pipeline status my-app

# Execute specific phase
delivery-pipeline step my-app planning
delivery-pipeline step my-app implementation
```

## Directory Structure

After installation, you'll have:

```
~/ai-server/
├── repos/                  # Git repositories
│   └── my-app/
│       ├── src/
│       ├── tests/
│       ├── docs/
│       ├── Dockerfile
│       └── README.md
├── obsidian-vault/         # Obsidian vault
│   └── Projects/
│       └── my-app/
│           ├── architecture.md
│           ├── tasks.md
│           └── verification.md
├── scripts/                # Automation scripts
│   ├── deliver-project
│   ├── verify-stages
│   ├── obsidian-cli
│   └── obsidian-sync
└── logs/                   # Execution logs
    └── deliveries/
        └── my-app-delivery.md
```

## Tips

1. **Start Simple**: Use `deliver-project start` for full automation
2. **Iterate**: Use individual steps when you need control
3. **Document**: Keep Obsidian vault in sync
4. **Verify**: Always run verification before release
5. **Review**: Don't skip code review step

## Troubleshooting

### GitHub Authentication
```bash
gh auth status
gh auth login
```

### Codex Authentication
```bash
codex login status
codex login
```

### Sync Issues
```bash
obsidian-sync bidirectional my-app
```
