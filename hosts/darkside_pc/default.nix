{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/disk_pc.nix
    ./modules/pc_soft.nix
    ./modules/flatpak.nix
    ./modules/zshAliasses.nix
    ./modules/keyboard_center.nix
    #---Опциональное
    ./../../modules/optional/common.nix
    ../../modules/optional/gaming.nix
    ../../modules/optional/luch.nix
    ./modules/ollama.nix
  ];
  my.autoLogin.enable = true;   # ← включаем автологин для себя
  my.luch.role = "sender";      # ← ПК транслирует экран на ноутбук
}
