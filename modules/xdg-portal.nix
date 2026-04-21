{config, pkgs, ...}:

{


 # Настройка xdg-desktop-portal
  xdg.portal = {
    enable = true;
    config = {
      common.default = [ "niri"  "gnome" "gtk" ];
      "org.freedesktop.impl.portal.Settings" = { default = [ "gtk" ]; };
      "org.freedesktop.impl.portal.FileChooser" = { default = [ "gtk" ]; };
      "org.freedesktop.impl.portal.Screenshot" = { default = [ "niri" ]; };
    };
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr

    ];
  };
}
