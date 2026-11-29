// Usage: node build.js <input.md> <output.html>
// Requires markdown-it and mermaid installed next to this script (node_modules).
const fs = require('fs');
const path = require('path');
const md = require('markdown-it')({ html: true, linkify: true });
const [src, out] = process.argv.slice(2);
const defaultFence = md.renderer.rules.fence;
md.renderer.rules.fence = (t, i, o, e, s) => {
  const tok = t[i];
  if (tok.info.trim() === 'mermaid') return `<pre class="mermaid">${md.utils.escapeHtml(tok.content)}</pre>`;
  return defaultFence(t, i, o, e, s);
};
const body = md.render(fs.readFileSync(src, 'utf8'));
const mermaid = fs.readFileSync(path.join(__dirname, 'node_modules/mermaid/dist/mermaid.min.js'), 'utf8');
const html = `<!DOCTYPE html><html><head><meta charset="utf-8"><style>
body{font-family:Segoe UI,Arial,sans-serif;font-size:11pt;line-height:1.5;color:#222}
table{border-collapse:collapse;width:100%;margin:1em 0}th,td{border:1px solid #bbb;padding:4px 8px;text-align:left;vertical-align:top}th{background:#f0f0f0}
pre{background:#f6f8fa;padding:8px;white-space:pre-wrap;word-wrap:break-word}code{font-family:Consolas,monospace;font-size:10pt}
pre.mermaid{background:none;text-align:center;white-space:normal}
h1,h2,h3{page-break-after:avoid}h1,h2{border-bottom:1px solid #ddd}
@page{margin:18mm}
</style></head><body>${body}<script>${mermaid}</script>
<script>mermaid.initialize({startOnLoad:false});mermaid.run();</script></body></html>`;
fs.writeFileSync(out, html);
