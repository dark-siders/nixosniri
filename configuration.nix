{
  config,
  pkgs,
  lib,
  inputs,
  username,
  ...
}:

{
  imports = [
    ./modules # default.nix
  ];

  #--- Загрузчик ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # networking.hostName = "nixos"; # Define your hostname.

  documentation.enable = false;
  ##Enable Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  home-manager.backupFileExtension = ".bak";

  nix.settings.auto-optimise-store = true;

  system.stateVersion = "26.05";

}
