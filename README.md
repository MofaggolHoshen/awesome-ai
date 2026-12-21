# Awesome AI

**A growing collection of practical AI skills, agents, instructions, and plugins.**

Explore reusable AI workflows, learn how they are built, and contribute capabilities for the tools and platforms you use.

This repository is for people creating and sharing **AI agent skills**, **custom instructions**, **AI agents**, and **plugins**. Every contribution should have a focused purpose, clear setup requirements, realistic examples, and documented limitations.

## What you'll find here

- **Skills** - reusable workflows that help an AI assistant complete a specific task.
- **Agents** - role- or task-specific assistants with clear responsibilities and boundaries.
- **Instructions** - guidance that shapes how an AI assistant behaves in a project or context.
- **Plugins and extensions** - integrations that package capabilities for a particular host or ecosystem.
- **Examples and authoring guidance** - starting points for designing, documenting, and improving AI customizations.

Formats and installation paths vary between AI platforms. Contributions should identify their intended host and follow that platform's conventions rather than claiming universal compatibility.

## Browse the repository

The repository currently contains the following skills:

| Skill | Purpose | Notable requirements |
| --- | --- | --- |
| [markdown-to-pdf](./skills/markdown-to-pdf/SKILL.md) | Convert Markdown, including tables, code blocks, and Mermaid diagrams, to PDF on Windows. | Node.js/npm and Microsoft Edge or Google Chrome |
| [oop-clean-code-architect](./skills/oop-clean-code-architect/SKILL.md) | Apply strict object-oriented design and clean-code standards across languages and coding tasks. | A coding agent that supports reusable skill instructions |
| [senior-engineer-pro](./skills/senior-engineer-pro/SKILL.md) | Provide context-driven senior engineering guidance for implementation, review, debugging, testing, and refactoring. | A coding agent that supports reusable skill instructions |
| [video-transcript](./skills/video-transcript/SKILL.md) | Transcribe YouTube links or local media files to plain text while preserving the original spoken language. | Python 3.9+, ffmpeg, yt-dlp, and faster-whisper or openai-whisper |

Open a skill's `SKILL.md` file for its workflow, usage instructions, dependencies, and limitations.

The project also welcomes contributions for **agents**, **custom instructions**, and **plugins**. These categories will be added as content is contributed.

## Getting started

1. Browse the skills above and open the documentation for an item that interests you.
2. Check its stated platform, requirements, and usage instructions.
3. Adapt it to your AI assistant or workflow, following the host's supported installation method.
4. To contribute an improvement or a new item, read the [contribution guide](./CONTRIBUTING.md).

There is no single installer for every item in this repository. Use the instructions included with each contribution and the documentation for its target platform.

## Contribute an AI skill, agent, instruction, or plugin

Contributions are welcome, including new examples, fixes, clearer documentation, and platform-specific integrations. Before submitting:

- Give the item a focused purpose and a descriptive name.
- State the intended platform, dependencies, and setup steps.
- Include realistic usage examples and explain important limitations.
- Keep instructions safe, honest, and specific; don't claim capabilities the item does not have.
- Check that links and referenced files work, and that examples match the implementation.

See [CONTRIBUTING.md](./CONTRIBUTING.md) for suggested layouts and a detailed quality checklist.

## Suggested contribution layout

```text
.
├── skills/          # Reusable task workflows
├── agents/          # Purpose-built AI assistants
├── instructions/    # Reusable behavior and project guidance
├── plugins/         # Host-specific integrations and packages
├── README.md        # Project overview and entry point
└── CONTRIBUTING.md  # Authoring and contribution guide
```

This is a guide to the intended organization, not a claim that every category already has content. Only add category directories when there is a contribution for them. A contribution may use a different structure when its target platform requires one.

## Search this collection

Looking for an **AI skill repository**, **AI agent examples**, **custom AI instructions**, or **AI assistant plugins**? Start with the skill folders and search for the task, tool, or platform you're interested in. Contributions should use precise titles and descriptions so people can understand what an item does before opening it.

## License

No license file is currently included. Ask the maintainers for permission before reusing or redistributing content; do not assume the repository is licensed for reuse.
