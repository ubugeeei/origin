# Apps

Status as of December 23, 2026.

## Nix-managed desktop apps on this machine

- Ardia (default browser)
- Rex (terminal)
- Raycast
- azooKey
- Karabiner-Elements
- Zed
- VS Code
- Claude
- ChatGPT (the OpenAI Codex desktop app)
- Discord
- Firefox
- Google Chrome
- Orca
- Gmail
- Google Calendar
- Twitter
- Obsidian
- Slack
- Spotify
- Zoom

These are exposed directly into `/Applications` after `darwin-rebuild switch`.

## Nix-managed CLI apps

- Codex CLI
- rtk
- worktrunk (`wt`)
- tokei, rust-script, Tauri CLI, Kani
- elan (Lean), Idris 2, Yarn
- AWS CLI
- Google Workspace CLI (`gam`)
- GitHub CLI
- GitLab CLI
- Docker CLI
- Colima
- Bun
- MoonBit
- mise
- just
- ush
- tmux
- Vite+ (`vp`)
- starship
- Neovim
- Node.js shims via `vp env`
- modern Unix utilities like `bat`, `eza`, `fd`, `ripgrep`, `delta`, `dust`, `duf`, `bottom`, `procs`, `sd`, `xh`

## Requested but not yet Nix-managed here

- Gmail and Google Calendar as dedicated native vendor apps
- Vide IDE

## Why these are not all in the flake yet

- `Ardia` and `Rex` update themselves. Activation installs the pinned release only when the app is missing from `/Applications`, so it never downgrades a newer copy. See [manual-steps.md](manual-steps.md#rex-terminal).
- `kani` is custom-packaged from the upstream release bundle, linked to the exact Rust nightly it was built with.
- `azooKey` is now custom-packaged in this repo, but input-source enablement still needs macOS settings plus logout/login.
- `vite-plus` is custom-packaged in this repo from the official platform-specific CLI package for the active OS and architecture, and Home Manager prepares `~/.vite-plus` so `vp env` can own Node.js shims.
- `mise` is installed from nixpkgs as a task runner. Tool management and auto-install are disabled; its shims are removed from PATH. Bun, Deno, Go, Rust, Java, Haskell, uv, jj, just, dprint, git-cliff, wasm-pack, and Pkl are managed by Nix. delstack and markgate are pinned upstream binary packages. Node.js and pnpm are managed by the Nix-packaged Vite+ CLI.
- `moonbit` is custom-packaged in this repo from MoonBit's public macOS arm64 CLI and core downloads. Upstream currently serves those downloads via `latest` aliases, so the package is pinned by hash and needs a hash refresh when MoonBit rotates the artifact.
- `Claude` is custom-packaged in this repo from Anthropic's public universal macOS build. The file name is content-addressed, so both the version and the build id are pinned in `src/tynix/src/pkgs/claude-desktop.tynix`. Resolve the current pair with `curl -sI https://api.anthropic.com/api/desktop/darwin/universal/dmg/latest/redirect` or `https://downloads.claude.ai/releases/darwin/universal/RELEASES.json`.
- `ChatGPT` comes from the nixpkgs `chatgpt` package. The standalone `Codex.app` was discontinued in July 2026 and folded into the ChatGPT desktop app, so the OpenAI coding agent GUI now ships as `ChatGPT.app` from the `codex-app-prod` channel. The `codex` CLI stays a separate nixpkgs package under Home Manager.
- `Orca` is custom-packaged in this repo from the Apple Silicon zip attached to [stablyai/orca](https://github.com/stablyai/orca) GitHub releases. nixpkgs `orca` is the GNOME screen reader, so the attribute here is named `orca-mac`. The bundled `orca` CLI is linked into the package's `bin`. Refresh the pin with `curl -s https://api.github.com/repos/stablyai/orca/releases/latest`, whose asset `digest` is the hash to convert.
- `rtk` comes from the nixpkgs `rtk` package. It is a CLI proxy that compresses command output before it reaches a coding agent, so it lives in `home.packages` next to `codex`.
- `worktrunk` comes from the nixpkgs `worktrunk` package, built from [max-sixty/worktrunk](https://github.com/max-sixty/worktrunk). It manages Git worktrees for parallel agent runs and installs as `wt`. Its shell completions cover bash, fish, nushell, and zsh, so `ush` gets none of them here.
- Gmail, Google Calendar, and Twitter are web services, so they are currently represented as Chrome app bundles rather than native vendor apps.
- `Vide` is not open-source, so this repo does not package it. `Orca` is the main IDE; `Zed` and `VS Code` are kept to verify editor integrations and LSP behavior.
