{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "winbox-fhs-env";
  targetPkgs = pkgs: with pkgs; [
    # Графический стек и драйверы
    libGL
    libGLU
    mesa            
    libxkbcommon    
    
    # Библиотеки Qt и плагины
    qt6.qtbase
    
    # Базовый X11 и XCB
    xorg.libX11
    xorg.libxcb
    xorg.libXfixes
    xorg.xcbutilwm
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil
    
    # Системные зависимости
    fontconfig
    freetype
    dbus
    zlib
    icu
    libsecret
    glibc
  ];

  profile = ''
    # 1. Помогаем Qt найти графические плагины (убрали .bin)
    export QT_PLUGIN_PATH=${pkgs.qt6.qtbase}/${pkgs.qt6.qtbase.qtPluginPrefix}
    
    # 2. Принудительно подключаем системные драйверы видеокарты
    export LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:$LD_LIBRARY_PATH
    
    # 3. Указываем платформу для работы в Niri через XWayland
    export QT_QPA_PLATFORM=xcb
    
    # 4. Стандартные переменные для корректной работы GUI
    export XDG_RUNTIME_DIR=/run/user/$(id -u)
  '';

  runScript = "bash";
}).env
