{ pkgs, ... }:

{
  imports = [
    ./anki.nix
    ./default-apps.nix
    ./security.nix
    ./office.nix
    ./files.nix
    ./spotify.nix
    ./science.nix
    ./browsers.nix
    ./media.nix
  ];

  # unstable: 26.11's 1.0.171 wrapper stages modules flat, but that build wants <name>-<ver>/ -> "Cannot find module discord_desktop_core"
  home.packages = [ (pkgs.unstable.discord.override { withVencord = true; }) ];

  programs.obsidian.enable = true;
}
