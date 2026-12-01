# VSCodium

The module installs VSCodium and copies [settings.json](settings.json) and [keybindings.json](keybindings.json) verbatim to `~/.config/VSCodium/User/` at user-manager startup and system activation. This replaces local edits, regardless of `XDG_CONFIG_HOME`.

The settings select Bash, right-click paste, and copy on selection for the integrated terminal, and Kitty for the external terminal. Workspace settings can still override user settings, and other profiles have their own settings. A new integrated terminal loads saved preferences. See [editor settings](https://code.visualstudio.com/docs/configure/settings).

## Desktop launch environment

An overlay customizes the shared `pkgs.vscodium` used by installation and extension provisioning. Desktop entries and their actions add `--force-user-env`, while terminal CLI launches retain their inherited environment. The system supplies fnm and Bash integration, but Node versions remain user-managed. Integrated-terminal and extension-host Node selection are separate environments. Apply the change and fully exit VSCodium before reopening it. See [Nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/) and the [launcher environment explanation](../../../tutorial/nix.md#script-interpreters-and-launcher-environments).

## Extensions

The [extension guide](extensions/readme.md) describes the writable default-profile store, minimum baseline, global CLI updates and managed Python reconciliation. The editor package, generated VSIX and mutable profile have separate lifecycles; a system rollback does not rewind user data.
