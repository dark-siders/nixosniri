{ pkgs, ... }:

{
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };

## Переменные окружения
environment.sessionVariables = {
  # Для Wayland
  XDG_SESSION_TYPE = "wayland";
  XDG_CURRENT_DESKTOP = "niri";
  XDG_SESSION_DESKTOP = "niri";
};


}
