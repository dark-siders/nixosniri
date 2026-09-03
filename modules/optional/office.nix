{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    telegram-desktop
    anydesk
    qbittorrent
    obsidian
    remmina
    chromium
    kdePackages.kdeconnect-kde
    opencode
  ];
}
