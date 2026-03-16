#!/bin/bash
# OpenClaw AI Server Installation Script
# Sets up the complete directory structure and configuration

set -e

echo "=============================================="
echo "  OpenClaw AI Server Installation"
echo "=============================================="
echo ""

# Configuration
BASE_DIR="$HOME/ai-server"
REPO_URL="https://github.com/patrickshu1997/openclaw-ai-server"

echo "Installing to: $BASE_DIR"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

if ! command -v gh >/dev/null 2>&1; then
  echo "❌ GitHub CLI (gh) not found"
  echo "   Install: https://cli.github.com/"
  exit 1
fi

if ! command -v codex >/dev/null 2>&1; then
  echo "❌ Codex CLI not found"
  echo "   Install: npm install -g @openai/codex"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "❌ GitHub CLI not authenticated"
  echo "   Run: gh auth login"
  exit 1
fi

echo "✅ Prerequisites OK"
echo ""

# Create directory structure
echo "Creating directory structure..."

mkdir -p "$BASE_DIR"/{repos,workspace,logs/pipelines,logs/deliveries,knowledge,templates,scripts}
mkdir -p "$BASE_DIR/obsidian-vault"/{Inbox,Projects,Skills,Templates,Meetings}

echo "✅ Directories created"
echo ""

# Copy templates
echo "Installing templates..."

if [ -d "templates" ]; then
  cp -r templates/* "$BASE_DIR/templates/" 2>/dev/null || true
else
  # Create basic templates
  for template in project.md architecture.md design.md api.md tasks.md deployment.md usage.md decisions.md verification.md review.md release.md AGENTS.md; do
    touch "$BASE_DIR/templates/$template"
  done
fi

echo "✅ Templates installed"
echo ""

# Install scripts
echo "Installing scripts..."

# Copy scripts from this repo or create placeholders
for script in deliver-project verify-stages obsidian-cli obsidian-sync; do
  if [ -f "scripts/$script" ]; then
    cp "scripts/$script" "$BASE_DIR/scripts/"
    chmod +x "$BASE_DIR/scripts/$script"
  fi
done

echo "✅ Scripts installed"
echo ""

# Create vault README
cat > "$BASE_DIR/obsidian-vault/README.md" << 'EOF'
# OpenClaw AI Server Vault

This is the persistent knowledge base for AI-assisted software development.

## Structure

- **Inbox/** - Quick notes and ideas
- **Projects/** - Software project documentation
- **Skills/** - Skill definitions and guides
- **Templates/** - Document templates
- **Meetings/** - Meeting notes and decisions

## Quick Commands

```bash
obsidian-cli load <project>
obsidian-cli explain-architecture <project>
obsidian-cli show-api <project>
```
EOF

# Create main README
cat > "$BASE_DIR/README.md" << EOF
# AI Server

This directory contains the OpenClaw AI Server workspace.

## Structure

- repos/ - Git repositories
- workspace/ - Active working directory
- obsidian-vault/ - Knowledge base
- scripts/ - Automation scripts
- logs/ - Execution logs
- knowledge/ - System documentation
- templates/ - Document templates

## Quick Start

\`\`\`bash
# Start a new project
deliver-project start my-app "Build a REST API"

# Or step by step
deliver-project init my-app
deliver-project step my-app 1
\`\`\`

## Documentation

See the openclaw-ai-server repository for full documentation.
EOF

echo "✅ Configuration files created"
echo ""

# Add to PATH if needed
echo "Checking PATH..."
if [[ ":$PATH:" != *":$BASE_DIR/scripts:"* ]]; then
  echo ""
  echo "Add to your shell profile (.zshrc or .bashrc):"
  echo "  export PATH=\"\$PATH:$BASE_DIR/scripts\""
  echo ""
fi

# Summary
echo "=============================================="
echo "  Installation Complete!"
echo "=============================================="
echo ""
echo "Directory structure:"
ls -la "$BASE_DIR"
echo ""
echo "Next steps:"
echo "  1. Add scripts to PATH:"
echo "     export PATH=\"\$PATH:$BASE_DIR/scripts\""
echo ""
echo "  2. Create your first project:"
echo "     deliver-project start my-app \"Your requirement\""
echo ""
echo "  3. See documentation:"
echo "     $REPO_URL"
echo ""
