#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
AGENTS_DIR="$HOME/.agents"

echo "Bootstrapping Claude settings from $REPO_DIR"

# Ensure base directories exist
mkdir -p "$CLAUDE_DIR"/{agents,hooks,plans,skills,plugins/user}
mkdir -p "$AGENTS_DIR/skills"

# Symlink CLAUDE.md
if [ -f "$REPO_DIR/claude/CLAUDE.md" ]; then
    ln -sf "$REPO_DIR/claude/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
    echo "  Linked: CLAUDE.md"
fi

# Symlink agents
for f in "$REPO_DIR/claude/agents"/*.md; do
    [ -f "$f" ] || continue
    ln -sf "$f" "$CLAUDE_DIR/agents/"
    echo "  Linked: agents/$(basename "$f")"
done

# Symlink hooks
for f in "$REPO_DIR/claude/hooks"/*; do
    [ -f "$f" ] || continue
    ln -sf "$f" "$CLAUDE_DIR/hooks/"
    echo "  Linked: hooks/$(basename "$f")"
done

# Symlink plans
for f in "$REPO_DIR/claude/plans"/*.md; do
    [ -f "$f" ] || continue
    ln -sf "$f" "$CLAUDE_DIR/plans/"
    echo "  Linked: plans/$(basename "$f")"
done

# Symlink skills (directories)
for d in "$REPO_DIR/claude/skills"/*; do
    [ -d "$d" ] || [ -f "$d" ] || continue
    name="$(basename "$d")"
    if [ -d "$d" ]; then
        ln -sfn "$d" "$CLAUDE_DIR/skills/$name"
    else
        ln -sf "$d" "$CLAUDE_DIR/skills/$name"
    fi
    echo "  Linked: skills/$name"
done

# Symlink plugin configs
if [ -f "$REPO_DIR/claude/plugins/installed_plugins.json" ]; then
    ln -sf "$REPO_DIR/claude/plugins/installed_plugins.json" "$CLAUDE_DIR/plugins/"
    echo "  Linked: plugins/installed_plugins.json"
fi
if [ -f "$REPO_DIR/claude/plugins/known_marketplaces.json" ]; then
    ln -sf "$REPO_DIR/claude/plugins/known_marketplaces.json" "$CLAUDE_DIR/plugins/"
    echo "  Linked: plugins/known_marketplaces.json"
fi

# Symlink ~/.agents skills
for d in "$REPO_DIR/agents/skills"/*; do
    [ -d "$d" ] || continue
    ln -sfn "$d" "$AGENTS_DIR/skills/$(basename "$d")"
    echo "  Linked: ~/.agents/skills/$(basename "$d")"
done

if [ -f "$REPO_DIR/agents/.skill-lock.json" ]; then
    ln -sf "$REPO_DIR/agents/.skill-lock.json" "$AGENTS_DIR/"
    echo "  Linked: ~/.agents/.skill-lock.json"
fi

# Settings template
if [ -f "$REPO_DIR/claude/settings.json.template" ] && \
   [ ! -f "$CLAUDE_DIR/settings.json" ]; then
    echo ""
    echo "Creating settings.json from template..."
    cp "$REPO_DIR/claude/settings.json.template" "$CLAUDE_DIR/settings.json"
    echo "  NOTE: Edit ~/.claude/settings.json to customize for this machine"
    echo "        (update hook paths, permissions, etc.)"
fi

echo ""
echo "Bootstrap complete!"
echo ""
echo "Next steps:"
echo "  1. Run 'claude login' if you need to authenticate"
echo "  2. Edit ~/.claude/settings.json if hook paths need updating"
echo "  3. Run 'claude plugin install' to reinstall marketplace plugins"
