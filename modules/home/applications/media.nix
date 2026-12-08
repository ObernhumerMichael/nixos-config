{ pkgs, ... }:

{
  programs.obs-studio = {
    enable = true;
    # screen capture on GNOME uses OBS's built-in PipeWire source
    plugins = [ pkgs.obs-studio-plugins.obs-vkcapture ];
  };

  home.packages = with pkgs; [
    vlc
    ffmpeg
    mediainfo
    loupe
    pinta
    yt-dlp
  ];
}
