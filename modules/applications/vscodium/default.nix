# Manage VSCodium user settings, keybindings, and extension provisioning.
{ pkgs, ... }:
let
    # Pass both source files verbatim as credentials.
    credentials = [
        "vscodium-settings:${./settings.json}"
        "vscodium-keybindings:${./keybindings.json}"
    ];
in
{
    imports = [ ./extensions ];
    environment.systemPackages = [ pkgs.vscodium ];

    # Share one package between desktop launchers and extension provisioning.
    nixpkgs.overlays = [
        (final: prev: {
            vscodium = prev.vscodium.overrideAttrs (old: {
                # Resolve the shell environment for desktop launches without altering CLI launches.
                desktopItems = map (
                    item:
                    item.override (
                        args:
                        let
                            # Detect upstream launcher changes instead of silently dropping the flag.
                            forceEnv =
                                exec:
                                assert prev.lib.hasPrefix "codium " exec;
                                "codium --force-user-env ${prev.lib.removePrefix "codium " exec}";
                        in
                        {
                            exec = forceEnv args.exec;
                            actions = prev.lib.mapAttrs (
                                _: action: if action ? exec && action.exec != null then action // { exec = forceEnv action.exec; } else action
                            ) (args.actions or { });
                        }
                    )
                ) old.desktopItems;
            });
        })
    ];

    # Supply the same managed files when either user unit runs tmpfiles.
    systemd.user.services.systemd-tmpfiles-setup.serviceConfig.LoadCredential = credentials;
    systemd.user.services.nixos-activation.serviceConfig.LoadCredential = credentials;

    # Replace both files while preserving existing permissions.
    systemd.user.tmpfiles.rules = [
        "f+^ %h/.config/VSCodium/User/settings.json :0644 - - - vscodium-settings"
        "f+^ %h/.config/VSCodium/User/keybindings.json :0644 - - - vscodium-keybindings"
    ];
}
