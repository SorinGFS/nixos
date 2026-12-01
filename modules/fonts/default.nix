# Supply the shared desktop and coding fonts.
{ pkgs, ... }:
{
    fonts.packages = with pkgs; [
        nerd-fonts.meslo-lg
        jetbrains-mono
        fira-code
        cascadia-code
        source-code-pro
    ];
}
