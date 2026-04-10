{ config, pkgs, ... }:

let
  # Импортируем модуль декларативного Flatpak без использования Flakes
  nix-flatpak = fetchTarball "https://github.com/gmodena/nix-flatpak/archive/main.tar.gz";
in
{
  imports = [
    "${nix-flatpak}/modules/nixos.nix"
  ];

  # 1. Включаем саму службу flatpak
  services.flatpak.enable = true;

  # 2. Добавляем репозиторий Flathub (если еще не добавлен)
  services.flatpak.remotes = [
    { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
  ];

  # 3. Список приложений для установки
  services.flatpak.packages = [
    "com.thincast.client"
  ];

  # Важно для корректного отображения иконок и работы меню
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  xdg.portal.config.common.default = "gtk";
}

