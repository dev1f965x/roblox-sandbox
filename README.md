# roblox-sandbox

Hands-on Roblox (Luau) exercises. One folder per exercise.

## Requirements

- [Roblox Studio](https://create.roblox.com)
- [Rokit](https://github.com/rojo-rbx/rokit)
- [VS Code](https://code.visualstudio.com) (recommended extensions are suggested when the repository is opened)

## Getting started

```sh
git clone https://github.com/dev1f965x/roblox-sandbox.git
cd roblox-sandbox
rokit install
rojo plugin install
rojo serve 01-hello-world
```

Then in Studio: open a Baseplate → **Plugins** → **Rojo** → **Connect**.

To get Studio-aware autocompletion for another exercise, point
`luau-lsp.sourcemap.rojoProjectFile` in `.vscode/settings.json` to that exercise's `default.project.json`.

## Checks

```sh
stylua --check .
selene .
```

Both run in CI on every pull request.

## Exercises

| Folder           | Topic                              |
| ---------------- | ---------------------------------- |
| `01-hello-world` | Verify the VS Code → Rojo → Studio pipeline |
| `02-kill-brick`  | Spawn a part that kills characters on touch |
| `03-coins`       | Collect respawning coins tracked on the leaderboard |
| `04-tagged-coins` | Collect coins placed in Studio and found by the `Coin` tag |
| `05-datastore`    | Save coins across sessions with DataStoreService |
| `06-remote-events` | Buy a speed boost through a button checked by the server |
| `07-modules` | Share coin and shop logic through ModuleScripts |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).
