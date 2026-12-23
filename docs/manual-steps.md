# Manual Steps

## Required Admin Steps

1. Install Xcode Command Line Tools.
2. Run the Nix installer and approve the administrator prompt.
3. Re-run the bootstrap script after Nix is installed.

## App Gaps

The current flake intentionally leaves a few macOS-specific items outside the activation path until we have a reliable package source:

- `Vide` installation, because it is not open-source and is not packaged by this repo

## Editor Notes

`Orca` is the main IDE. `Zed` and `VS Code` are installed to verify editor integrations and LSP behavior.

`Vide` is not open-source, so it stays outside this repository-managed setup.

## Ardia Browser

`Ardia` is the only everyday browser. Chrome and Firefox are kept for compatibility checks, and the Gmail, Google Calendar, and Twitter launchers use Chrome.
Activation installs Ardia when it is missing; set it as the default browser from Ardia itself.

## Rex Terminal

`Rex` is the only terminal. Activation installs it when it is missing, and it updates itself afterwards.
This repo manages the key bindings, font, padding, cursor style, and quick terminal placement, and starts Rex at login. `Shift+Space` toggles the quick terminal.

1. Import `~/.config/rex/themes/Origin Dark` in `Settings` > `Themes` and select it for light and dark.
2. In `Settings` > `Terminal`, set the line height to `8`%, make the Option key send Alt, and turn cursor blinking off.

Restart Rex after the first apply; it reads the managed preferences only at launch.

## Vite+ Runtime Notes

`vp env` is now the Node.js runtime manager for this setup.

- `vp env setup` and `vp env on` are applied automatically during Home Manager activation.
- `vp env install` still downloads the actual Node.js runtime lazily the first time you need it.
- `ush` means "ubugeeei sh", the modern `sh` developed by ubugeeei. It is the default login shell in this setup and uses the shared `vp` shims fine for project pins.
- Session-local `vp env use <version>` eval is still the better fit for zsh, so use `vp env exec ...` from `ush` when you need a one-off override.

## azooKey Enablement

`azooKey` itself is packaged by this repository now, but macOS still needs the normal user-side enablement flow after installation:

1. Log out and log back in.
2. Open `Settings` > `Keyboard` > `Input Sources`.
3. Add `azooKey` under Japanese input sources.
4. Select it from the menu bar input menu.

## Karabiner-Elements Permissions

`Karabiner-Elements` is now installed by Nix and configured for:

- `Command+Space` -> Raycast
- `Control+Option+Left` -> Raycast `Left Half`
- `Control+Option+Right` -> Raycast `Right Half`
- `Control+Option+Up` -> Raycast `Maximize Width`
- `Control+Option+Down` -> Raycast `Restore`
- disable the built-in Mac keyboard while the Bluetooth `HHKB-Hybrid_1` is connected

This keeps native macOS `Option+Arrow` and `Option+Shift+Arrow` text navigation and selection free for editors and text fields.

After the app is installed, open `Karabiner-Elements` once and approve the requested macOS permissions such as Accessibility and Input Monitoring. Without those approvals, the launcher hotkeys and built-in keyboard disablement will not take effect.

For the window shortcuts, open Raycast once, make sure the built-in Window Management extension is enabled, and allow the command deeplinks the first time Raycast asks.

## Suggested Next Follow-Up

If you add more Nova variants later, drop the files into `assets/fonts` and they will be packaged automatically. The remaining follow-up we might still want is:

- regular and bold font variants
- fallback font settings for Neovim and terminal apps
