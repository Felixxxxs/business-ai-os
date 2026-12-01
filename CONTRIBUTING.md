# Contributing to business-ai-os

Thanks for helping make this better. This project is a template, so every contribution has to work for *someone else's* business, not just yours.

## Ways to contribute

- **Report a problem**: open an Issue using the template.
- **Share how you use it**, ask questions, discuss ideas: GitHub Discussions.
- **Improve the template**: a fix, a clearer template file, documentation.

## Workflow

1. Fork the repo and create a branch: `feat/<short-name>`, `fix/<short-name>` or `docs/<short-name>`.
2. Make your change. Keep it focused: one concern per pull request.
3. If you touched `.claude/hooks/`, run `bash .claude/hooks/test-hooks.sh` and add test cases.
4. Update `CHANGELOG.md` under `## [Unreleased]`.
5. Open a pull request and fill in the template. A maintainer reviews it; expect questions, not rubber stamps.

## Ground rules for template content

- **No real business data.** No real company names, people, prices, customers or credentials. Use `{{placeholders}}` in templates.
- **Generic over specific.** A template should work for a consultancy, a SaaS startup and a small agency.
- **Keep the always-loaded context small.** Every line added to the root `CLAUDE.md` costs every user tokens in every session. Justify it.
- **Portable scripts.** Hooks run on Linux, macOS and Windows (Git Bash). No hardcoded paths, quote every path, guard optional tools like `jq`.
- **English** for all template text.
- **Data protection is not optional.** Changes follow `docs/data-protection.md`: nothing reads `restricted/`.

## Licensing of contributions

By submitting a pull request you agree that your contribution is licensed under the [MIT License](LICENSE) of this project.

## Code of Conduct

This project follows the [Code of Conduct](CODE_OF_CONDUCT.md). Be kind, be specific, assume good intent.
