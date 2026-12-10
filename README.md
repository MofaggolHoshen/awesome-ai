# Awesome AI

**A practical, growing collection of AI skills, agents, instructions, and plugins.**

Explore reusable AI workflows, learn how they are put together, and contribute new capabilities for the tools and platforms you use.

This repository is for people creating and sharing **AI agent skills**, **custom instructions**, **AI agents**, and **plugins**—from focused task helpers to larger, tool-enabled workflows. Each contribution should be understandable, useful, and easy to adapt.

## What you'll find here

- **Skills** — focused, reusable workflows that help an AI assistant complete a particular task.
- **Agents** — role- or task-specific assistants with a clear purpose and boundaries.
- **Instructions** — reusable guidance that shapes how an AI assistant works in a project or context.
- **Plugins and extensions** — integrations that package capabilities for a particular host or ecosystem.
- **Examples and authoring guidance** — starting points for designing, documenting, and improving AI customizations.

Formats and installation paths vary between AI platforms. Contributions should identify their intended host and follow that platform's conventions rather than claiming universal compatibility.

## Browse the repository

The collection currently includes:

- [Skills](./skills/) — reusable task workflows, including the video transcription example below.

The project also welcomes contributions for **agents**, **custom instructions**, and **plugins**. These categories will be added as contributions arrive.

### Example: video transcript skill

The [`video-transcript` skill](./skills/video-transcript/SKILL.md) demonstrates a focused workflow for creating a plain-text transcript from a YouTube link or local audio/video file. It keeps the original spoken language and documents its dependencies, usage, options, and limitations.

## Getting started

1. Browse a category above and open the documentation for an item that interests you.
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

Looking for an **AI skill repository**, **AI agent examples**, **custom AI instructions**, or **AI assistant plugins**? Start with the category folders and search for the task, tool, or platform you're interested in. Contributions should use precise titles and descriptions so people can understand what an item does before opening it.

## License

No license file is currently included. Ask the maintainers for permission before reusing or redistributing content; do not assume the repository is licensed for reuse.
