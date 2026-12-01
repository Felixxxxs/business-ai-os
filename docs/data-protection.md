# Data protection and model routing

A business brain holds the most sensitive information a company has: customer conversations, deal terms, people's contact details. Using it with a cloud language model means deciding, for every kind of data, **which model may see it and in what form.** This document is that decision, written down. It is binding for this template.

## 1. What never belongs in the brain

- **Product source code.** The brain runs the business, not the product. Keep code repositories separate, with their own access rules and tooling.
- **Production data.** No exports from customer systems, no databases, no logs containing customer data.
- **Credentials.** No keys, passwords or tokens in any file. They live in `.env`, which Claude cannot read.
- **Special categories of personal data** (health, religion, private financial data of individuals) and material under professional secrecy, unless you run tier 4 (below) and have checked your legal obligations.

## 2. The routing policy

| Data | Examples | Class | May reach a cloud model? | How |
|---|---|---|---|---|
| Public information | Web research on a company or person, press releases, public profiles | `public` | ✅ in clear text | Any model. |
| Own business content | Knowledge base, strategy, content, pricing, procedures | `internal` | ✅ | Preferably tier 2 or higher |
| Interactions | Emails, messages, call notes, CRM history | `confidential` | ⚠️ pseudonymized only | Tier 3 (privacy gateway) |
| Transcripts and confidential conversations | Meeting recordings, material under NDA, incidents a customer disclosed | `restricted` | ⚠️ never raw; a pseudonymized summary at most | Summarize locally first, then tier 3 |
| Credentials, source code, production data | | n/a | ❌ never | Not in the brain at all |

Every file can declare its class in frontmatter (`classification: internal | confidential | restricted`). Folders named `restricted/` and files matching `*.restricted.*` are **blocked for Claude** (section 4).

## 3. Model hosting tiers

Claude Code is the harness: hooks and rules run locally on your machine. Which model answers is configurable.

| Tier | Model access | Data residency | Suitable for |
|---|---|---|---|
| 1 | Claude via the Anthropic API | US | `public`, `internal`; trying the template out |
| 2 | **Claude via Amazon Bedrock or Google Vertex AI in an EU region** | EU, under your cloud provider's contract | **Recommended default** for `internal` business data |
| 3 | Any of the above **behind a privacy gateway** that pseudonymizes requests | as tier 1 or 2, but the model sees only pseudonyms | `confidential` data such as CRM interactions |
| 4 | Self-hosted open-weights model behind a gateway | your infrastructure | maximum sovereignty. **Experimental:** these models are noticeably weaker at multi-file agentic work; test before relying on it |

Check the current data-processing terms, retention settings and regional model availability of whichever provider you choose. This document is not legal advice.

### Configuration examples

Set these in your shell, or in the `env` block of `.claude/settings.local.json` (git-ignored, so per machine):

```jsonc
// Tier 2: Amazon Bedrock, EU region
{ "env": { "CLAUDE_CODE_USE_BEDROCK": "1", "AWS_REGION": "eu-central-1" } }

// Tier 2: Google Vertex AI, EU region
{ "env": { "CLAUDE_CODE_USE_VERTEX": "1", "CLOUD_ML_REGION": "europe-west1", "ANTHROPIC_VERTEX_PROJECT_ID": "<your-project>" } }

// Tier 3 / 4: route every request through your gateway
{ "env": { "ANTHROPIC_BASE_URL": "https://<your-gateway>" } }
```

See the Claude Code documentation on third-party model providers and LLM gateways for authentication details.

## 4. What the template enforces, and where that ends

| Control | Mechanism |
|---|---|
| Claude cannot read `restricted/` folders or `*.restricted.*` files | `settings.json` deny rules |
| Shell commands that touch restricted paths are blocked | `careful-cmd.sh` hook |
| Restricted paths are excluded from repo-wide search | `.ignore` file (respected by ripgrep) |
| Prompts containing credentials, IBANs, card or social security numbers are stopped before they are sent | `prompt-scan.sh` hook |
| Credentials are unreadable | `settings.json` deny rules + `guard.sh` |

**Limits, stated plainly:**
- These controls reduce risk; they are not a sandbox. A model could still find an unusual way to read a file, and hooks only see Claude's own tool calls.
- Anything you paste into the chat is sent as it is, unless the prompt scanner recognizes a pattern. Names and free text are not recognized.
- Pseudonymized data is still personal data under GDPR and the Swiss FADP: it lowers risk, it does not remove legal obligations.
- Full protection of confidential data requires tier 3 or 4.
