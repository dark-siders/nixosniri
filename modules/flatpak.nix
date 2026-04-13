{ config, pkgs, ... }:





# let
#   # Импортируем модуль декларативного Flatpak без использования Flakes
#   nix-flatpak = fetchTarball "https://github.com/gmodena/nix-flatpak/archive/main.tar.gz";
# in
# {
#   imports = [
#     "${nix-flatpak}/modules/nixos.nix"
#   ];

  # 1. Включаем саму службу flatpak
  # services.flatpak.enable = true;

  # 2. Добавляем репозиторий Flathub (если еще не добавлен)
  # services.flatpak.remotes = [
  #   { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
  # ];

  # 3. Список приложений для установки
  # services.flatpak.packages = [
  #   "com.thincast.client"
  #   "com.github.tchx84.Flatseal"
  # ];

services.flatpak.overrides = {
  "com.thincast.client" = {
    Context = {
      sockets = [ "wayland" "x11" "fallback-x11" ];
    };
  };
};


#Даем Flatpak доступ к системным шрифтам и темам
environment.sessionVariables = {
  XDG_DATA_DIRS = [ 
  "$XDG_DATA_DIRS"
  "/var/lib/flatpak/exports/share"
  "$HOME/.local/share/flatpak/exports/share"
  ];
};

fonts.fontDir.enable=true;





  # Важно для корректного отображения иконок и работы меню
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  # xdg.portal.config.common.default = "gtk";
}

