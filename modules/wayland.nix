{config, pkgs, ...}:

{
   
environment.sessionVariables = {
  # Принуждаем Qt (Kdenlive) и GTK использовать Wayland
  QT_QPA_PLATFORM = "wayland;xcb";
  GDK_BACKEND = "wayland,x11";
  
  # Исправляет запуск Electron-приложений (AniLibria и др.)
  NIXOS_OZONE_WL = "1";
  
  # Помогает приложениям найти дисплей в некоторых сессиях
  XDG_SESSION_TYPE = "wayland";
};

# Включаем порталы (без них Wayland-приложения часто падают при запуске)
# xdg.portal = {
#   enable = true;
#   extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
#   config.common.default = "*";
# };





}
