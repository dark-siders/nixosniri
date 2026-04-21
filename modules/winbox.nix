{ pkgs, ... }:

let
  # Окружение с библиотеками для запуска бинарника
  winbox-fhs = pkgs.buildFHSEnv {
    name = "winbox";
    targetPkgs = pkgs: with pkgs; [
      xorg.libX11
      xorg.libxcb
      xorg.libXfixes
      xorg.xcbutilwm
      xorg.xcbutilimage
      xorg.xcbutilkeysyms
      xorg.xcbutilrenderutil
      libGL
      libxkbcommon
      fontconfig
      freetype
      dbus
      zlib
      icu
      libsecret
    ];
    # Принудительно запускаем через XWayland для стабильности в Niri
    runScript = pkgs.writeScript "winbox-launch" ''
      export QT_QPA_PLATFORM=xcb
      # Укажите здесь путь, где у вас лежит бинарник
      exec /home/darkside/Загрузки/WinBox_Linux/WinBox "$@"
    '';
  };

  # Создаем пункт в меню приложений
  winbox-desktop = pkgs.makeDesktopItem {
    name = "winbox";
    desktopName = "WinBox 4";
    exec = "${winbox-fhs}/bin/winbox";
    icon = "/home/darkside/Загрузки/WinBox_Linux/assets/img/winbox.png";
    categories = [ "Network" ];
    terminal = false;
  };
in
{
  # Добавляем пакет и ярлык в систему
  environment.systemPackages = [
    winbox-fhs
    winbox-desktop
  ];

  # Разрешаем unfree, если внутри бинарника есть проприетарные компоненты
  # nixpkgs.config.allowUnfree = true; 
}
