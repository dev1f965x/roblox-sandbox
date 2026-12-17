# Contributing

## Workflow (GitHub Flow)

- `main` is always in a working state. Never push to it directly.
- Create a branch from `main`: `feat/<topic>`, `fix/<topic>`, `chore/<topic>`, `docs/<topic>`, `refactor/<topic>`, `ci/<topic>`.
- Open a pull request, make sure CI passes, then **squash and merge**.
- The branch is deleted automatically after merging.

## Commits

[Conventional Commits](https://www.conventionalcommits.org) with [gitmoji](https://gitmoji.dev), written in English:
`type(scope): emoji subject`

| Type       | Gitmoji | Use for                               | Example                                             |
| ---------- | ------- | ------------------------------------- | --------------------------------------------------- |
| `feat`     | ✨      | A new feature or exercise             | `feat(02-kill-brick): ✨ add part that kills on touch` |
| `fix`      | 🐛      | A bug fix                             | `fix(03-coins): 🐛 add missing debounce`             |
| `refactor` | ♻️      | Code change without behavior change   | `refactor(03-coins): ♻️ extract coin module`         |
| `docs`     | 📝      | Documentation                         | `docs: 📝 add exercise list to README`               |
| `chore`    | 🔧      | Configuration and tooling             | `chore: 🔧 bump rojo to 7.8.1`                       |
| `ci`       | 👷      | CI configuration                      | `ci: 👷 add selene to workflow`                      |

- The scope is the exercise folder, or omitted for repository-wide changes.
- Subject in imperative mood, lowercase, no trailing period.

## Pull requests

- One purpose per pull request.
- Fill in every item of the pull request template.
- `stylua --check .` and `selene .` must pass (enforced by CI).

## Code style

- Formatting is handled by StyLua and linting by Selene; do not fight the tools.
- Code, comments, and identifiers are in English.
- Player-facing text uses localization keys, never hard-coded strings.
