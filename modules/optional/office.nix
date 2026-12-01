{ pkgs, pkgs-unstable, ... }:
{
  environment.systemPackages = with pkgs; [
    telegram-desktop
    anydesk
    qbittorrent
    obsidian
    remmina
    chromium
    kdePackages.kdeconnect-kde
    pkgs-unstable.opencode
    nicotine-plus
    
  ];
}
