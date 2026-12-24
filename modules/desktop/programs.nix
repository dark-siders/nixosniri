{
  config,
  pkgs,
  inputs,
  pkgs-unstable,
  ...
}:
{

  environment.systemPackages = with pkgs; [
    pkgs-unstable.noctalia
    rofi
    grim
    slurp
    wl-clipboard
    cliphist
    wdisplays
    swayidle
    caffeine-ng
    xwayland
    xwayland-satellite
    xdg-utils
    wev
    setxkbmap
    swaynotificationcenter
    #---For  Neovim Soft---
    pyright
    nodejs
    python313Packages.lsprotocol
    python313
    uv

  ];
}
