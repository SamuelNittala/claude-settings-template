#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
AGENTS_DIR="$HOME/.agents"

echo "Syncing local changes to repository..."
echo ""

# Track if anything was synced
synced=0

# Copy agents (skip symlinks)
for f in "$CLAUDE_DIR/agents"/*.md; do
    [ -f "$f" ] || continue
    [ -L "$f" ] && continue
    cp "$f" "$REPO_DIR/claude/agents/"
    echo "  Copied: agents/$(basename "$f")"
    synced=1
done

# Copy hooks (skip symlinks)
for f in "$CLAUDE_DIR/hooks"/*; do
    [ -f "$f" ] || continue
    [ -L "$f" ] && continue
    cp "$f" "$REPO_DIR/claude/hooks/"
    echo "  Copied: hooks/$(basename "$f")"
    synced=1
done

# Copy plans (skip symlinks)
for f in "$CLAUDE_DIR/plans"/*.md; do
    [ -f "$f" ] || continue
    [ -L "$f" ] && continue
    cp "$f" "$REPO_DIR/claude/plans/"
    echo "  Copied: plans/$(basename "$f")"
    synced=1
done

# Copy skills (skip symlinks)
for d in "$CLAUDE_DIR/skills"/*; do
    [ -d "$d" ] || [ -f "$d" ] || continue
    [ -L "$d" ] && continue
    name="$(basename "$d")"
    if [ -d "$d" ]; then
        cp -r "$d" "$REPO_DIR/claude/skills/"
    else
        cp "$d" "$REPO_DIR/claude/skills/"
    fi
    echo "  Copied: skills/$name"
    synced=1
done

# Copy CLAUDE.md if not symlink
if [ -f "$CLAUDE_DIR/CLAUDE.md" ] && [ ! -L "$CLAUDE_DIR/CLAUDE.md" ]; then
    cp "$CLAUDE_DIR/CLAUDE.md" "$REPO_DIR/claude/"
    echo "  Copied: CLAUDE.md"
    synced=1
fi

# Copy plugin configs (skip symlinks)
if [ -f "$CLAUDE_DIR/plugins/installed_plugins.json" ] && \
   [ ! -L "$CLAUDE_DIR/plugins/installed_plugins.json" ]; then
    cp "$CLAUDE_DIR/plugins/installed_plugins.json" "$REPO_DIR/claude/plugins/"
    echo "  Copied: plugins/installed_plugins.json"
    synced=1
fi
if [ -f "$CLAUDE_DIR/plugins/known_marketplaces.json" ] && \
   [ ! -L "$CLAUDE_DIR/plugins/known_marketplaces.json" ]; then
    cp "$CLAUDE_DIR/plugins/known_marketplaces.json" "$REPO_DIR/claude/plugins/"
    echo "  Copied: plugins/known_marketplaces.json"
    synced=1
fi

# Copy ~/.agents skills (skip symlinks)
for d in "$AGENTS_DIR/skills"/*; do
    [ -d "$d" ] || continue
    [ -L "$d" ] && continue
    cp -r "$d" "$REPO_DIR/agents/skills/"
    echo "  Copied: ~/.agents/skills/$(basename "$d")"
    synced=1
done

if [ -f "$AGENTS_DIR/.skill-lock.json" ] && [ ! -L "$AGENTS_DIR/.skill-lock.json" ]; then
    cp "$AGENTS_DIR/.skill-lock.json" "$REPO_DIR/agents/"
    echo "  Copied: ~/.agents/.skill-lock.json"
    synced=1
fi

echo ""
if [ $synced -eq 0 ]; then
    echo "No local (non-symlinked) files found to sync."
    echo "Files that are symlinked to the repo are already in sync."
else
    echo "Sync complete!"
    echo ""
    echo "Review changes with: git diff"
    echo "Commit with: git add -A && git commit -m 'Update settings'"
fi
