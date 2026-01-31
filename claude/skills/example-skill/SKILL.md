# Example Skill

A template showing the skill definition format. Skills are slash commands that provide specialized capabilities.

## What Are Skills?

Skills are invoked with `/skill-name` in Claude Code. They:
- Provide focused instructions for specific tasks
- Can be triggered automatically based on context
- Are loaded on-demand (not every session)

## Trigger

Use this skill when the user asks to:
- Perform a specific task
- Use a particular workflow
- Invoke `/example-skill` directly

## Instructions

When this skill is invoked:

1. **First step**: Describe what to do first
2. **Second step**: Describe what to do next
3. **Third step**: Describe the final action

## How to Create Your Own Skill

1. Create a directory under `claude/skills/` (e.g., `my-skill/`)
2. Add a `SKILL.md` file inside that directory
3. Define triggers and instructions
4. Run `./bootstrap.sh` to create symlinks

### Skill Structure

```
claude/skills/
└── my-skill/
    └── SKILL.md      # Required: skill definition
    └── templates/    # Optional: additional resources
```

### Example Use Cases

**Code Review Skill:**
```markdown
# Code Review

## Trigger
When the user asks to review code or says "/review"

## Instructions
1. Read the files to review
2. Check for common issues
3. Provide feedback in a structured format
```

**Documentation Skill:**
```markdown
# Documentation

## Trigger
When the user asks to document code or says "/docs"

## Instructions
1. Analyze the code structure
2. Generate documentation following project conventions
3. Include examples where helpful
```

## Output Format

Describe how results should be presented:

- Use clear headings
- Include code examples when relevant
- Summarize key points

## Tips

- Keep skill scope focused
- Write clear trigger conditions
- Include examples in instructions
