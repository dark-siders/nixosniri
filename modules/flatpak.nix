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
      "com.usebottles.bottles"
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
        };
      };

      # Настройки для WinBox
      "com.mikrotik.WinBox" = {
        Context = {
          sockets = [ "x11" "fallback-x11" "wayland" ];
          filesystems = [ 
            "/run/opengl-driver:ro" 
            "xdg-run/flatpak-info:ro" 
            "xdg-config/fontconfig:ro" 
          ];
          device = [ "dri" ];
        };
        Environment = {
          "QT_QPA_PLATFORM" = "xcb";
          "LD_LIBRARY_PATH" = "/run/opengl-driver/lib";
        };
      };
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
