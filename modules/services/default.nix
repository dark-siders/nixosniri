{ ... }:

{
  imports = [
    ./flatpak.nix
    ./L2TP.nix
    ./network-extra.nix
    ./programs.nix
    ./services.nix
    ./ssh.nix
    ./virtualization.nix
  ];
}
