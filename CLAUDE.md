# {{COMPANY_NAME}} Business Brain

> Setup status: NOT FILLED IN. Replace every `{{placeholder}}` in this file and in `knowledge_base/`. Remove this line when done.

Markdown-based business operating system for {{COMPANY_NAME}}, read and updated by Claude. Not a code repo: editing business documents IS the work. North-star KPI: **{{NORTH_STAR_KPI}}**.

## Company (hard facts only)

- Legal entity: **{{LEGAL_ENTITY}}**, registered {{REGISTRATION_DATE}}, seat {{SEAT}}. Brand: **{{BRAND}}**.
- Offer: {{ONE_LINE_OFFER}}.
- Authoritative source for entity/legal facts: `knowledge_base/company/business.md`. If anything here conflicts with it, business.md wins.
- Do not restate products, ICP, personas, pricing or competitors here: pointers only. Restated knowledge rots.

## Team and ownership

| Person | Role | Owns (default domains) | Folder name |
|---|---|---|---|
| {{PERSON_1}} | {{ROLE_1}} | {{DOMAINS_1}} | `{{FOLDER_1}}` |

Every overview row carries an `owner`. The primary user is {{PERSON_1}}.

## Session behavior

- Do NOT bulk-read the knowledge base, the CRM, or any folder at session start. Load on demand.
- Overviews are the source of truth for the state of a domain. Read the overview before opening entity folders.
- Always launch Claude Code from the repo root.
- Shell commands: ALWAYS double-quote paths. Derive the repo root from `$CLAUDE_PROJECT_DIR` or `git rev-parse --show-toplevel`; never hardcode it.

## Folder map

```
knowledge_base/
  company/                 business, products, brand_guidelines, target_groups, pricing, funnel
  market/                  competitors, regulatory, sales-cycle
  playbooks/               craft knowledge, one file per topic
business/
  finance/                 finance-overview.md, planning, funding
  operations/              daily/ weekly/ monthly/ per person
  hr/ · legal/ · procurement/
marketing-sales/
  crm/                     leads/ partners/ customers/ + overviews (conventions: crm/README.md)
  content/ · events/ · outbound/ · inbound/
product/                   product-overview.md, roadmap.md, features/, research/
coach/                     founder coaching: profile, commitments, sessions
restricted/                blocked for Claude: transcripts, NDA material
.claude/                   hooks, rules, settings (data protection, working rules)
docs/                      data-protection.md
```

## Core conventions (always apply)

- Dates `YYYY-MM-DD` everywhere, including filenames. Times 24h. Timezone {{TIMEZONE}}. Weeks run Monday to Sunday (ISO 8601).
- Language: {{INTERNAL_LANGUAGE}} for internal docs; match the recipient's language externally.
- Currency: {{CURRENCY}}.
- Communication drafts: always file to the entity's `communication-drafts/YYYY-MM-DD-{channel}-{sender}-{label}.md`, never only as chat text. When a send is confirmed: create the `interactions/` log AND delete the draft, same response.
- Interaction logs: `interactions/YYYY-MM-DD-{type}-{label}.md`, append-only.
- Every change to an entity is also reflected in its domain overview, in the same response.
- Before creating any customer-facing content, read `knowledge_base/company/brand_guidelines.md`.
- Data protection: `.claude/rules/data-classification.md` (always on). Hosting tier: {{HOSTING_TIER}} (`docs/data-protection.md`).

## Knowledge base

Load on demand, by task: `.claude/rules/knowledge-loading.md` maps task types to mandatory reads. Never bulk-read. One fact lives in one file; everywhere else links to it.

## Git workflow

- Do not commit after every change. Commit when asked, typically once or twice a day, in one batch: `git pull --rebase`, review `git status`, stage, commit, push.

## Never

- Never delete a row from an overview: push its `follow_up_again_at` date instead. Overviews are permanent records.
- Never edit existing files in `interactions/` or any `*-log/` archive folder.
- Never commit `.env`, keys, or paste secrets into any file or prompt.
- Never read or work around the block on `restricted/` and `*.restricted.*`. Never put product source code or production data into this repo.
- Never state prices, legal terms or certification claims in customer-facing text without checking the knowledge base source.
- Never send anything on a person's behalf. Drafts only; humans send.
