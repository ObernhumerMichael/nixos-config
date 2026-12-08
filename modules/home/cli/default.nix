{ pkgs, ... }:

{
  imports = [
    ./tmux.nix
    ./nix-index.nix
    ./neovim.nix
  ];

  home.packages = with pkgs; [
    tree

    fastfetch
    dig
    speedtest-cli
    mtr

    man-pages
    man-pages-posix

    unzip
    zip
    p7zip
    rsync
    wl-clipboard
    jq
    tldr
    nvtopPackages.full
  ];

  services.tldr-update.enable = true;

  programs.bat.enable = true;
  programs.ripgrep.enable = true;
  programs.zoxide.enable = true;
  programs.btop = {
    enable = true;
    # finds libnvidia-ml in the driver runpath for the GPU panel
    package = pkgs.btop.override { cudaSupport = true; };
    settings.vim_keys = true;
  };
  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
  };
  programs.fzf = {
    enable = true;
    defaultOptions = [
      "--height 40%"
      "--layout reverse"
      "--border"
    ];
    fileWidget.options = [
      "--preview 'bat --style=numbers --color=always {}'"
    ];
    # leave Ctrl+R to atuin
    historyWidget.command = "";
  };
}
