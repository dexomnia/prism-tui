# prism-tui

Keyboard-first terminal control for [Prism Launcher](https://prismlauncher.org/).
One bash script that drives `fzf`, `gum` and `python3`.

The menu header shows the Prism Launcher logo beside the block-letter
`prism-tui` wordmark, with full 24-bit color. This is its plain shape:

```
           ▄▄▄▄
       ▄▄▀▀▀▀▀▀▀▀▄▄
   ▄▄▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▄▄   ████   ████   █████   ████  █   █         █████  █   █  █████
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀  █   █  █   █    █    █      ██ ██           █    █   █    █  
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀  █   █  █   █    █    █      █ █ █           █    █   █    █  
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀  ████   ████     █     ███   █ █ █  █████    █    █   █    █  
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀  █      █ █      █        █  █   █           █    █   █    █  
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀  █      █  █     █        █  █   █           █    █   █    █  
   ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀   █      █   █  █████  ████   █   █           █     ███   █████
       ▀▀▀▀▀▀▀▀▀▀▀▀
           ▄▄▄▄
```

## Features

- **Instance menu**: ENTER launch, `C-l` log, `C-o` folder, `C-e` edit config, `C-d` delete, `ESC` quit.
- **Pinned entries**: Add Instance, Accounts, Settings, Prism GUI.
- **Add Instance** from four sources:
  - Blank instance (Minecraft version picker, Fabric/Quilt/NeoForge/Forge loader).
  - **Modrinth modpack**: recommended (popular) list, search, filters for Minecraft version and loader.
  - **CurseForge modpack**: recommended (popular) list, search, filters for Minecraft version and loader.
  - **CurseForge .zip file** from Downloads.
- **Accounts**: list, add offline account, set active, remove.
- **Settings**: edit common `prismlauncher.cfg` keys (memory, JVM args, theme, and more).
  Settings and account changes pause and restart the Prism GUI so edits are kept.
- **CLI mode** for scripts and status bars.

## Requirements

- `bash`
- `fzf`
- `gum` (charmbracelet)
- `python3` (standard library only)
- `prismlauncher`
- A Linux desktop with Prism Launcher data in `~/.local/share/PrismLauncher`

## Install

```bash
git clone https://github.com/dexomnia/prism-tui.git
cd prism-tui
./install.sh
```

`install.sh` copies `prism-tui` to `~/.local/bin/prism-tui` (use `PREFIX=/some/dir` to change it).
Make sure `~/.local/bin` is in your `PATH`.

Run it:

```bash
prism-tui
```

## Usage

### Interactive

```
prism-tui
```

Menu keys:

| Key      | Action              |
|----------|---------------------|
| ENTER    | Launch instance / select |
| TAB      | Actions for the highlighted instance: Launch, Kill, Edit, Change Group, Folder, Export, Copy, Delete, Create Shortcut |
| Ctrl-l   | View last log       |
| Ctrl-o   | Open `.minecraft` folder |
| Ctrl-e   | Edit `instance.cfg` |
| Ctrl-d   | Delete instance     |
| ESC      | Quit                |

TAB opens the instance action menu, like the right-click menu in Prism Launcher.
`Edit` opens the instance tabs: Minecraft Log, Version, Mods, Resource Packs,
Shader Packs, Notes, Worlds, Servers, Screenshots, Settings and Other Logs.

Closing the terminal only exits the TUI. Prism Launcher and a running game keep going.

### Add Instance: Modrinth and CurseForge modpacks

Both modpack sources use the same layout:

- Top of the list shows recommended modpacks: the most popular packs right now.
- `[ Search … modpacks… ]` asks for a name.
- `[ Filter: Minecraft version… ]` narrows results to one Minecraft version.
- `[ Filter: Mod loader… ]` narrows results to Forge, NeoForge, Fabric or Quilt.
- `[ Clear filters ]` resets search and filters.
- Pick a pack, then pick a version. prism-tui downloads it to `~/Downloads`
  and imports it with `prismlauncher --import`.

Results come live from the Modrinth and CurseForge APIs and are cached for 10 minutes
in `~/.cache/prism-tui`. Run `prism-tui --clear-cache` to clear the cache.

Some CurseForge packs block third-party downloads. For those, download the pack
from the CurseForge website and use **CurseForge .zip file**.

### CLI

```
prism-tui [name]                      launch instance matching name
prism-tui --list                      list instances (display rows)
prism-tui --resolve <q>               print instance folder for query
prism-tui --add-instance <name> [mcver] [loader-uid loader-version]
prism-tui --versions                  first Minecraft versions
prism-tui --loader-latest <fabric|quilt|neoforge|forge> <mcver>
prism-tui --modrinth-search <q> [mcver] [loader]
prism-tui --modrinth-versions <project-id>
prism-tui --modrinth-download <url> <filename>
prism-tui --curseforge-search <q> [mcver] [loader-type]
prism-tui --curseforge-versions <mod-id>
prism-tui --curseforge-download <mod-id> <file-id> <filename>
prism-tui --settings-list
prism-tui --set <CfgKey> <value>
prism-tui --accounts | --account-add <name> | --account-use <name> | --account-remove <name>
prism-tui --clear-cache
prism-tui --version
prism-tui --help
```

CurseForge loader types: `1` Forge, `4` Fabric, `5` Quilt, `6` NeoForge.

## Version management

The project uses semantic versioning (`MAJOR.MINOR.PATCH`).

- The current version is the `VERSION="x.y.z"` line near the top of `prism-tui`.
- Every release has a git tag `vX.Y.Z` and an entry in `CHANGELOG.md`.

To cut a release:

1. Update `VERSION="..."` in `prism-tui`.
2. Add a section to `CHANGELOG.md`.
3. Commit and tag:

```bash
git add prism-tui CHANGELOG.md
git commit -m "release: v1.0.1"
git tag -a v1.0.1 -m "prism-tui 1.0.1"
git push origin main --tags
```

## Publish to GitHub

The repository is ready to push (local `main` branch with tag `v1.0.0`).
Create the remote and push with the GitHub CLI:

```bash
gh repo create prism-tui --public --source=. --push --description "Keyboard-first terminal control for Prism Launcher"
git push origin --tags
```

## Notes

- The CurseForge browse uses the public CurseForge API key that Prism Launcher ships with.
- Your Prism Launcher files are read from `~/.local/share/PrismLauncher`.
  Prism Launcher must exit before prism-tui edits `prismlauncher.cfg` or `accounts.json`;
  prism-tui handles that automatically and refuses while a game is running.

## License

MIT
