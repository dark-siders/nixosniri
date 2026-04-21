{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "winbox-fhs-env";
  targetPkgs = pkgs: with pkgs; [
    # Базовый X11 и XCB
    xorg.libX11
    xorg.libxcb
    xorg.libXfixes
    
    # Утилиты XCB (в NixOS они часто лежат в xorg.xcbutil...)
    xorg.xcbutilwm
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil
    # Для GLX в NixOS обычно достаточно libGL, 
    # но если ldd просит именно libxcb-glx, добавим его через основной пакет xcb
    
    # Графика и системные
    libGL
    libxkbcommon
    fontconfig
    freetype
    dbus
    zlib
    icu
    libsecret
  ];
  runScript = "bash";
}).env
