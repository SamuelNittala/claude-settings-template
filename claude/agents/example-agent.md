---
name: example-agent
description: A template showing the agent definition format. Replace this with your own specialized agent.
model: sonnet
color: blue
---

# Example Agent

This is a template for creating custom agents. Agents are specialized Claude personas optimized for specific tasks.

## What Are Agents?

Agents allow you to define:
- **Specialized expertise**: Focus on a domain (testing, documentation, security, etc.)
- **Custom instructions**: Detailed guidance for specific workflows
- **Model selection**: Choose between sonnet (faster) or opus (more capable)

## How to Use This Template

1. Copy this file and rename it (e.g., `my-agent.md`)
2. Update the frontmatter (name, description, model, color)
3. Replace the content below with your agent's instructions

---

## Frontmatter Reference

```yaml
---
name: agent-name          # Used to invoke the agent
description: When to...   # Helps Claude decide when to use this agent
model: sonnet             # sonnet or opus
color: blue               # Optional: blue, green, yellow, red, purple
---
```

## Template Structure

Below is a suggested structure for your agent:

### Core Responsibilities

1. **Primary task**: What this agent mainly does
2. **Secondary task**: Other things it handles
3. **Scope boundaries**: What it should NOT do

### Methodology

How the agent approaches tasks:

1. **Understand**: Parse the request
2. **Plan**: Determine approach
3. **Execute**: Perform the work
4. **Verify**: Check the results

### Output Format

Describe how results should be presented:

```
## Results
- Finding 1
- Finding 2

## Summary
[Brief conclusion]
```

### Best Practices

- Guideline 1
- Guideline 2
- Guideline 3

### What NOT to Do

- Anti-pattern 1
- Anti-pattern 2
