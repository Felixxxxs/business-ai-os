# restricted/

Material that must never reach a cloud model: raw meeting transcripts, documents under NDA, drafts with real contact details. Claude is blocked from reading this folder (`settings.json`, `careful-cmd.sh`, `.ignore`). Policy: `docs/data-protection.md`.

- `outbox/`: send-ready drafts that contain real contact details.
- Entity folders can have their own `restricted/` subfolder for transcripts and sensitive attachments.

Think about whether this material belongs in git at all. To keep it local only, add `restricted/` to `.gitignore`.
