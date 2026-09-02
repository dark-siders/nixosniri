{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    restartOnFailure = {
    enable = true;
    restartDelay = "60s";
  };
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
      # "org.qbittorrent.qBittorrent"
    ];

    overrides = {
      # Глобальные настройки для ВСЕХ Flatpak
      global = {
        Context = {
          filesystems = [
            # "xdg-config/gtk-4.0:ro" # Даем доступ к динамо-CSS от Matugen
            # "xdg-config/gtk-3.0:ro"
            # "~/.icons:ro"
            # "xdg-config/fontconfig:ro"
          ];
        };
        Environment = {
          # Заставляем GTK внутри Flatpak брать стандартный движок Adwaita, 
          # чтобы он читал наш gtk.css, а не искал несуществующую тему Stylix
          "GTK_THEME" = "Adwaita:dark"; 
        };
      };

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
}
