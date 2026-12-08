{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nautilus
    file-roller
    gparted
    veracrypt
    # unstable: 35.0.3 fails on 26.11's qtbase 6.12.1 (missing QFileInfo include); builds on 6.12.0
    unstable.nextcloud-client # desktop entry; the service below only autostarts it
  ];

  programs.ranger.enable = true;

  services.nextcloud-client = {
    enable = true;
    package = pkgs.unstable.nextcloud-client;
    startInBackground = true;
  };
}
