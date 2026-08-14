{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    
    # Репозитории
    remotes = [
      { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
    ];

    # Список приложений
    packages = [
      "com.thincast.client"
      "com.github.tchx84.Flatseal"
      "net.armatik.Kitsune"
      "ru.linux_gaming.PortProton"
      "runtime/org.freedesktop.Platform.VulkanLayer.gamescope/x86_64/25.08"
      "com.mikrotik.WinBox"
         ];

    overrides = {
      # Настройки для Thincast
      "com.thincast.client" = {
        Context = {
          device = [ "all" ];
          sockets = [ "wayland" "x11" "fallback-x11" ];
        };
        Environment = { 
          "LD_LIBRARY_PATH" = "/run/opengl-driver/lib";
          "XDG_ACTIVATION_TOKEN"= "1";
        };
      };

      # Настройки для WinBox
# "com.mikrotik.WinBox" = {
#   Context = {
#     sockets = [ "x11" "fallback-x11" "wayland" ];
#     # Добавляем доступ к системным либам, где лежит xcb-cursor
#     filesystems = [ 
#       "/run/opengl-driver:ro" 
#       "xdg-run/flatpak-info:ro" 
#       "xdg-config/fontconfig:ro"
#       "/run/current-system/sw/lib:ro" # ВАЖНО: проброс системных либ
#     ];
#     device = [ "dri" ];
#   };
#   Environment = {
#     "QT_QPA_PLATFORM" = "xcb"; 
#     # Указываем, где искать плагины и либы внутри
#     "LD_LIBRARY_PATH" = "/run/opengl-driver/lib:/run/current-system/sw/lib";
#     "QT_XCB_GL_INTEGRATION" = "none"; # Убирает ошибки GLX, если они будут
#   };
# };
    };
  };

  # Переменные окружения для шрифтов и иконок
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;xcb";
    XDG_DATA_DIRS = [
      "/var/lib/flatpak/exports/share"
      "$HOME/.local/share/flatpak/exports/share"
    ];
  };

  fonts.fontDir.enable = true;

  # xdg.portal = {
  #   enable = true;
  #   extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  #   config.common.default = [ "gtk" ];
  #   config.niri.default = [ "gtk" ]; # Важно для работы в Niri
  # };
}
