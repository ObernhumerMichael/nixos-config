{ pkgs, ... }:

{
  home.packages = with pkgs; [
    vlc
    ffmpeg
    mediainfo
    loupe
    pinta
    yt-dlp
  ];
}
