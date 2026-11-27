{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/disk_nb.nix
    ./modules/zshAliasses.nix
    ./modules/flatpak.nix
    #---Опциональное
   ../../modules/optional/common.nix 
   ../../modules/optional/luch.nix
  ];
  my.autoLogin.enable = true;   # ← включаем автологин для себя
   my.luch.role = "receiver";   # ← ноутбук показывает экран ПК
}
