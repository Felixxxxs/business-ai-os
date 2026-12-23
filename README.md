# business-ai-os

**A folder structure for running a company with Claude Code.**

`business-ai-os` is a template repository for [Claude Code](https://claude.com/claude-code). It gives the AI a persistent, structured memory of your business: a knowledge base it grounds itself in, a CRM made of folders and markdown files, and a place for operations, product and coaching.

It is not an app. It is a folder of markdown files. Editing business documents *is* the work, and Claude does most of the editing.

> Status: **v0.3.0, the structure, the data protection layer and the working rules.** This version ships the folders, the templates, the conventions, the guardrails for sensitive data and the rules that keep Claude grounded in your knowledge base. The procedures that operate on them (skills, agents, further hooks) follow step by step: see the [roadmap](ROADMAP.md). The structure comes from a system that has run a real B2B company for months.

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
restricted/               blocked for Claude: transcripts, NDA material
.claude/                  hooks, rules, settings: data protection and working rules
docs/                     data-protection.md
```

## How the parts fit

| Part | Where | What it is for |
|---|---|---|
| Context | `CLAUDE.md` | The always-on index: company facts, conventions, folder map. Pointers, never restated knowledge. |
| Knowledge | `knowledge_base/` | The single source of truth for company and market knowledge. Loaded on demand, one fact in one file. |
| Entities | `marketing-sales/crm/`, `marketing-sales/events/` | Every relationship is a folder: a profile, an append-only interaction history, unsent drafts. |
| Overviews | one table per domain | A permanent record with one row per entity and a follow-up date on every active row. Nothing lives only in someone's head. |
| Restricted zone | `restricted/` | Transcripts, NDA material and anything with real contact details are blocked for Claude. |

## Data protection

A business brain holds customer conversations and deal terms. Before you put real data in, read [docs/data-protection.md](docs/data-protection.md).

| Built in | What it does |
|---|---|
| Data classes | `public` · `internal` · `confidential` · `restricted`, with a routing policy per class |
| Restricted zone | `restricted/` folders and `*.restricted.*` files are blocked for Claude (deny rules, shell guard, search exclusion) |
| Prompt scanner | Stops prompts containing credentials, IBANs, card or social security numbers before they are sent |
| Secret and log guard | Blocks edits to `.env` and key files, and to append-only interaction logs |
| Hosting tiers | From the Anthropic API to Claude in an EU region, a privacy gateway, or a self-hosted model |

These controls reduce risk; they are not a sandbox. Details and limits: [docs/data-protection.md](docs/data-protection.md). The hooks have a regression suite: `bash .claude/hooks/test-hooks.sh`.

## Working rules

Three rules in `.claude/rules/` shape how Claude works in the brain. Edit them as your business grows.

| Rule | What it does |
|---|---|
| Context discipline | Overviews before entity folders, targeted reads instead of bulk reads. Keeps sessions fast and cheap. |
| Knowledge loading | Maps task types to the knowledge base files Claude must read first: brand guidelines before any outward text, the pricing file before any price. |
| Customer-facing style | Loaded only when working in `marketing-sales/` or on a draft: one ask per message, no unbacked claims, drafts only. |

## Maintainer

- **Felix Zeeb** ([@Felixxxxs](https://github.com/Felixxxxs))

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Ideas and questions go to GitHub Discussions.

## License

[MIT](LICENSE). Use it, fork it, build on it, sell services around it.
