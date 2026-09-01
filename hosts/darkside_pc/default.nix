{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/disk_pc.nix
    ./modules/pc_soft.nix
    ./modules/gaming.nix
    ./modules/flatpak.nix
    ./modules/zshAliasses.nix
  ];
}
