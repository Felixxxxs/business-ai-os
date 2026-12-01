# Data classification (always on)

Policy: `docs/data-protection.md`. Obligations:

- Never try to read, search, summarize or print anything in a `restricted/` folder or a `*.restricted.*` file, by any tool or workaround. If a task needs it, ask the user.
- Never put credentials, product source code or production data into the brain.
- New files with personal data carry `classification: confidential` (interactions, CRM entities) or `restricted` (raw transcripts, contact details) in frontmatter.
- Research on a person or company gets name, company and role only, never interaction history or internal notes.
