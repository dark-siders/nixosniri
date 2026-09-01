{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    obs-studio
    wf-recorder
    vlc
    mpv
    imv
    amberol
    cmus
    yt-dlp
    ffmpeg
    kdePackages.kdenlive
  ];
}
