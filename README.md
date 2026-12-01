# business-ai-os

**A folder structure for running a company with Claude Code.**

`business-ai-os` is a template repository for [Claude Code](https://claude.com/claude-code). It gives the AI a persistent, structured memory of your business: a knowledge base it grounds itself in, a CRM made of folders and markdown files, and a place for operations, product and coaching.

It is not an app. It is a folder of markdown files. Editing business documents *is* the work, and Claude does most of the editing.

> Status: **v0.1.0, the structure.** This first version ships the folders, the templates and the conventions. The procedures that operate on them (skills, hooks, agents) follow step by step: see the [roadmap](ROADMAP.md). The structure comes from a system that has run a real B2B company for months.

## Why

A founder with a small team has to cover sales, marketing, finance, product, operations, hiring and their own development. Most AI tooling helps with one task at a time and forgets everything afterwards. This repo gives the AI a persistent, structured memory of your business, so that context compounds instead of evaporating.

## Quick start

1. Click **Use this template** on GitHub and create a **private** repository (your business data belongs in a private repo).
2. Clone it and open Claude Code **in the repo root**.
3. Replace the `{{placeholders}}` in `CLAUDE.md` and fill in `knowledge_base/company/`. You can ask Claude to interview you: it reads the templates and asks for what is missing.
4. Create your first lead: copy `marketing-sales/crm/leads/_template/` to `marketing-sales/crm/leads/<company-slug>/` and add a row to `lead-pipeline-overview.md`.

## The structure

```
CLAUDE.md                 root index: company facts, conventions, folder map
knowledge_base/
  company/                business, products, pricing, target groups, funnel, brand guidelines
  market/                 competitors, regulatory, sales cycle
  playbooks/              craft knowledge, one file per topic
marketing-sales/
  crm/                    leads/ · partners/ · customers/, each with an entity template and an overview
  content/ · events/ · inbound/ · outbound/
business/                 finance/ · operations/ · hr/ · legal/ · procurement/
product/                  overview, roadmap, features/, research/
coach/                    founder coaching: profile, commitments, sessions
restricted/               material that must never reach a cloud model
```

## How the parts fit

| Part | Where | What it is for |
|---|---|---|
| Context | `CLAUDE.md` | The always-on index: company facts, conventions, folder map. Pointers, never restated knowledge. |
| Knowledge | `knowledge_base/` | The single source of truth for company and market knowledge. Loaded on demand, one fact in one file. |
| Entities | `marketing-sales/crm/`, `marketing-sales/events/` | Every relationship is a folder: a profile, an append-only interaction history, unsent drafts. |
| Overviews | one table per domain | A permanent record with one row per entity and a follow-up date on every active row. Nothing lives only in someone's head. |
| Restricted zone | `restricted/` | Transcripts, NDA material and anything with real contact details stay out of prompts. |

## Maintainer

- **Felix Zeeb** ([@Felixxxxs](https://github.com/Felixxxxs))

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Ideas and questions go to GitHub Discussions.

## License

[MIT](LICENSE). Use it, fork it, build on it, sell services around it.
