# CRM

Leads, partners and customers share one shape: a folder per relationship.

```
<type>s/<slug>/
  account.md               company profile, fit, buying committee (near-immutable identity)
  interactions/            append-only history: YYYY-MM-DD-{type}-{label}.md
  communication-drafts/    unsent outbound: YYYY-MM-DD-{channel}-{sender}-{label}.md (deleted on send)
  call-meeting-prep/       YYYY-MM-DD-{call|meeting}-prep-{person}.md
  internal/                internal-only notes
  restricted/              raw transcripts, NDA material: must not reach a cloud model
```

New entities are copied from `<type>s/_template/`.

## account.md

```yaml
entity: lead            # lead | partner | customer
classification: confidential
company: <name>
segment: <slug>         # matches a segment or persona in knowledge_base/company/target_groups.md
source: <slug>          # inbound | referral-<name> | event-<slug> | outbound-<channel> | campaign-<id>
created: YYYY-MM-DD
```

## Overviews

`leads/lead-pipeline-overview.md`, `partners/partner-overview.md` and `customers/customer-overview.md` are permanent records: one row per entity, one line with a link, and a `follow_up_again_at` date on every active row. Never delete a row, push its follow-up date instead.
