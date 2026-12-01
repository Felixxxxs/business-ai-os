# restricted/

Material that must never reach a cloud model: raw meeting transcripts, documents under NDA, drafts with real contact details. Do not paste it into a prompt and do not ask Claude to read it.

- `outbox/`: send-ready drafts that contain real contact details.
- Entity folders can have their own `restricted/` subfolder for transcripts and sensitive attachments.

Think about whether this material belongs in git at all. To keep it local only, add `restricted/` to `.gitignore`.
