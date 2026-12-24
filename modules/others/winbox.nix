{ pkgs, ... }:

let
  winbox-fhs = pkgs.buildFHSEnv {
    name = "winbox";
    targetPkgs =
      pkgs: with pkgs; [
        # Графика и драйверы
        libGL
        libGLU
        mesa
        libxkbcommon

        # Библиотеки Qt и плагины
        qt6.qtbase

        # X11 и XCB
        libx11
        libxcb
        libxfixes
        libxcb-wm
        libxcb-image
        libxcb-keysyms
        libxcb-render-util

        # Системные зависимости
        fontconfig
        freetype
        dbus
        zlib
        icu
        libsecret
      ];

    runScript = pkgs.writeScript "winbox-launch" ''
      # Исправленный путь к плагинам Qt
      export QT_PLUGIN_PATH=${pkgs.qt6.qtbase}/${pkgs.qt6.qtbase.qtPluginPrefix}

      # Проброс системных драйверов
      export LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:$LD_LIBRARY_PATH

      # Принудительный XWayland для Niri
      export QT_QPA_PLATFORM=xcb

      # Рабочая папка = папка с бинарником, чтобы бекапы писались на диск
      cd /home/darkside/Загрузки/WinBox_Linux

      # Путь к бинарнику
      exec ./WinBox "$@"
    '';
  };

  winbox-desktop = pkgs.makeDesktopItem {
    name = "winbox";
    desktopName = "WinBox 4";
    comment = "MikroTik RouterOS configuration tool";
    exec = "${winbox-fhs}/bin/winbox";
    icon = "/home/darkside/Загрузки/WinBox_Linux/assets/img/winbox.png";
    categories = [ "Network" ];
    terminal = false;
  };
in
{
  environment.systemPackages = [
    winbox-fhs
    winbox-desktop
  ];
}
