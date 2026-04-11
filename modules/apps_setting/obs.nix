{config, pkgs, ...}:
{

xdg.portal = {
  # enable = true;
  # Для Niri и других Wayland-композиторов лучше всего подходит gtk-портал и gnbe-портал
  extraPortals = [ 
    pkgs.xdg-desktop-portal-gnome 
    pkgs.xdg-desktop-portal-gtk 
  ];
  # config.common.default = "*"; # Разрешаем всем порталам работать по умолчанию
};

# PipeWire обязателен для захвата звука и видео в Wayland
# services.pipewire = {
#   enable = true;
#   alsa.enable = true;
#   pulse.enable = true;
# };

environment.systemPackages = with pkgs; [ 
obs-studio-plugins.obs-pipewire-audio-capture
obs-studio-plugins.wlrobs
]; 

} ## end Config File
