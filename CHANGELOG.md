# Changelog

All notable changes to this template are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.3.0] - 2026-12-23

### Added
- Working rules in `.claude/rules/`: `context-discipline.md` (overviews first, targeted reads), `knowledge-loading.md` (task types mapped to mandatory knowledge base reads) and `style-customer-facing.md` (obligations for outward text, scoped to `marketing-sales/` and drafts).

## [0.2.1] - 2026-12-01

### Fixed
- Hooks on macOS without `jq`: the fallback parser relied on a GNU-only `sed` pattern, so BSD `sed` extracted nothing and every check let the call pass. The fallback now uses portable extended regular expressions.

## [0.2.0] - 2026-12-01

### Added
- Data protection layer: a prompt scanner that stops credentials, IBANs, card and social security numbers before a prompt is sent; a shell guard and deny rules that block `restricted/` folders and `*.restricted.*` files; a guard that blocks edits to secret files and to append-only logs.
- Data classes (`public`, `internal`, `confidential`, `restricted`) with a routing policy, and model hosting tiers: `docs/data-protection.md`.
- Always-on rule `.claude/rules/data-classification.md`.
- Regression suite for the hooks (`.claude/hooks/test-hooks.sh`), run in CI on Linux and macOS, with and without `jq`.

## [0.1.0] - 2026-12-01

### Added
- The folder structure: knowledge base (company, market, playbooks), CRM (leads, partners, customers) with entity templates and overview tables, content, events, inbound and outbound, business (finance, operations, HR, legal, procurement), product, coach and the restricted zone.
- Root `CLAUDE.md` with company facts, the folder map and the conventions.
- Project files: licence, contributing guide, code of conduct, security policy, issue and pull request templates.
