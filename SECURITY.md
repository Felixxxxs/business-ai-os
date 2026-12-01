# Security

## Reporting a vulnerability

If you find a security issue in the hooks, scripts or configuration of this template (for example a guard that can be bypassed), please **do not open a public issue**. Use GitHub's **"Report a vulnerability"** button on the Security tab to file a private advisory.

## Your own data

This repository is a template. Your business brain will contain confidential information.

- Create your copy as a **private** repository.
- Keep credentials in `.env` (git-ignored). `.env.example` lists the variable names only.
- The `guard.sh` hook blocks edits to secret files and `settings.json` denies Claude read access to `.env`. These are safety nets, not a substitute for care.
- Enable GitHub secret scanning and push protection on your copy.
