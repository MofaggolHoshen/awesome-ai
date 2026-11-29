---
name: markdown-to-pdf
description: Convert a Markdown file (tables, code blocks, Mermaid diagrams) to a PDF on Windows using markdown-it + mermaid and headless Edge/Chrome. Use when asked to "convert markdown to pdf" or export a .md document as PDF.
---

# Markdown to PDF (Windows)

Pipeline: `markdown-it` renders MD to HTML, `mermaid` draws ```` ```mermaid ```` blocks in the browser, headless Edge (or Chrome) prints the HTML to PDF. No pandoc/LaTeX needed.

Requirements: Node.js/npm and Microsoft Edge or Google Chrome.

## Usage

Run the bundled script from this skill's `scripts` folder (next to this `SKILL.md`):

```powershell
& "<skill-folder>\scripts\convert.ps1" -InputFile "<path\to\doc.md>" [-OutputFile "<path\to\doc.pdf>"]
```

- Output defaults to the input path with a `.pdf` extension.
- The script creates a temporary work folder under `$env:USERPROFILE`, installs `markdown-it` and `mermaid` there, builds HTML via `scripts\build.js`, prints the PDF, and deletes the work folder.

## Verify

Check the PDF exists. For Mermaid, optionally confirm the diagram rendered by dumping the DOM of the generated HTML (`--dump-dom`) and counting `<svg` occurrences (expect > 0).

## Notes

- Styling (fonts, table borders, margins) lives in the `<style>` block in `scripts\build.js`.
- Ignore the harmless `fallback_task_provider` message printed by Edge.
- Only create/overwrite the PDF the user asked for; leave no temp files behind.
