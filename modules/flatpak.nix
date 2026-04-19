{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    
    # Репозитории (теперь через модуль nix-flatpak)
    remotes = [
      { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
    ];

    # Список приложений
    packages = [
      "com.thincast.client"
      "com.github.tchx84.Flatseal"
      "net.armatik.Kitsune"
      "com.mikrotik.WinBox"
    ];

    overrides = {
      "com.thincast.client" = {
        Context = {
            ### Блок для орисовки удаленного изображения
            device = ["all"];
          sockets = [ "wayland" "x11" "fallback-x11" ];
        };
### Block Opengl
        Environment = { 
            "LD_LIBRARY_PATH" = "/run/opengl-driver/lib";};
      };
    };
  };

  # Переменные окружения для шрифтов и иконок
  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "/var/lib/flatpak/exports/share"
      "$HOME/.local/share/flatpak/exports/share"
    ];
  };

  fonts.fontDir.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
}
