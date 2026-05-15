{ config, pkgs, ... }:

{

environment.sessionVariables = {
    OBS_USE_EGL = "1";
    NIXOS_OZONE_WL = "1";

};

  xdg.portal = {
    enable = true;
    
    # Настройки приоритетов для разных интерфейсов
    config = {
      common = {
        default = [ "gtk" ];
      };
      # Для настроек и выбора файлов в Niri/GNOME окружении лучше всего подходит GTK
      "org.freedesktop.impl.portal.Settings" = { default = [ "gtk" ]; };
      "org.freedesktop.impl.portal.FileChooser" = { default = [ "gtk" ]; };
    };

    # Явное указание для сессии Niri
    config.niri.default = [  "gnome" "gtk" ]; 

    extraPortals = with pkgs; [
      # xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr 
#лучше убрать, если используешь GNOME портал,
      # чтобы избежать неопределенности при захвате экрана.
    ];

    # Это поможет приложениям быстрее понимать, в какой они среде
      xdgOpenUsePortal = true;
  };

}
