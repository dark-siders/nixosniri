{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/disk_nb.nix
    ./modules/zshAliasses.nix
    ./modules/flatpak.nix
  ];
}
