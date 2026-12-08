{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nixfmt
    unstable.claude-code
    nodejs
    # hunspellDicts.all duplicates every dict file -> ln "File exists" in configurePhase
    (rstudio.override {
      hunspellDicts = builtins.removeAttrs hunspellDicts [ "all" ];
    })
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  imports = [
    ./vscode.nix
  ];
}
