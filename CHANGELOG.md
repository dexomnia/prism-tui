# Changelog

All notable changes to prism-tui are listed here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning: [Semantic Versioning](https://semver.org/).

## [1.1.1] - 2026-12-20

### Changed
- Menu header now shows the Prism Launcher logo beside the block-letter `prism-tui` wordmark.

## [1.1.0] - 2026-12-20

### Added
- TAB opens an action menu for the highlighted instance: Launch, Kill (when running),
  Edit, Change Group, Folder, Export, Copy, Delete, Create Shortcut.
- Edit submenu with instance tabs: Minecraft Log, Version, Mods, Resource Packs,
  Shader Packs, Notes, Worlds, Servers, Screenshots, Settings, Other Logs.
- Aligned colored tables for Modrinth and CurseForge search and version lists.

## [1.0.0] - 2026-12-20

### Added
- Interactive terminal menu for Prism Launcher: launch, logs, folder, edit, delete.
- Pinned entries: Add Instance, Accounts, Settings, Prism GUI.
- Offline account management (list, add, set active, remove).
- Settings editor for common `prismlauncher.cfg` keys.
- Add Instance wizard for blank instances, Modrinth modpacks and CurseForge modpacks.
- Modrinth modpack browse: recommended list, search, and filters by Minecraft version and loader.
- CurseForge modpack browse: recommended list, search, and filters by Minecraft version and loader.
- CurseForge `.zip` import from Downloads.
- CLI mode: `--list`, `--resolve`, `--add-instance`, `--versions`, `--loader-latest`,
  `--modrinth-search`, `--modrinth-versions`, `--modrinth-download`,
  `--curseforge-search`, `--curseforge-versions`, `--curseforge-download`,
  `--settings-list`, `--set`, `--accounts`, `--account-add`, `--account-use`,
  `--account-remove`, `--clear-cache`, `--version`, `--help`.
- Version flag `--version`.
