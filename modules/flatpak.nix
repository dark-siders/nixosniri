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
     "com.usebottles.bottles"
     "com.mikrotik.WinBox"
     ];

    overrides = {
      "com.thincast.client" = {
        Context = {
            ### Блок для орисовки удаленного изображения
            device = ["all"];
          sockets = [ "wayland" "x11" "fallback-x11"  ];
                 };
### Block Opengl
        Environment = { 
            "LD_LIBRARY_PATH" = "/run/opengl-driver/lib";};
      };

# "com.mikrotik.WinBox" = {
#         Context = {
#             ### Блок для орисовки удаленного изображения
#             device = ["dri"];
#           sockets = [ "wayland" "x11" "fallback-x11"  ];
#           filesystems = [
# "xdg-config/fontconfig:ro" "/run/opengl-driver:ro"
# ];
#
#                  };
# #             ### Block Opengl
#         Environment = { 
#             "LD_LIBRARY_PATH" = "/run/opengl-driver/lib";
#             "QT_QPA_PLATFORM" = "xbc";
#
#             };
#       };



    };










  }; #Flatpak services end







  # Переменные окружения для шрифтов и иконок
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland;xcb";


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
