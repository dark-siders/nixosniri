{config, pkgs, ...}:

{


 # Настройка xdg-desktop-portal
  xdg.portal = {
    enable = true;
    config = {
      common.default = [ "niri" "gtk" ];
      "org.freedesktop.impl.portal.Settings" = { default = [ "niri" ]; };
      "org.freedesktop.impl.portal.FileChooser" = { default = [ "gtk" ]; };
      "org.freedesktop.impl.portal.Screenshot" = { default = [ "niri" ]; };
    };
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk

    ];
  };
}
