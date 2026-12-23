# Context discipline (always on)

- Never bulk-read the CRM, the knowledge base, or any large folder. Read the overview or index file first, then only the specific files the task needs.
- Overviews before entity files: `lead-pipeline-overview.md`, `partner-overview.md`, `customer-overview.md` summarize the pipeline. Open an entity folder only when working that entity.
- Files over ~50KB: read targeted sections with offset/limit or grep, never whole.
- Never read committed binary artifacts (PDFs, images, spreadsheets) unless the task is about that file.
- When a task needs many files read (research, audits, summaries across folders), delegate to a subagent and consume its summary.
- If no Grep/Glob tool is available in a session, use Bash (`rg`, `grep -rn`, `find`) scoped to a directory. Give subagents the same instruction.
