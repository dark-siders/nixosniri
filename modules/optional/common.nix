{ pkgs, ... }:
{
  imports = [
    ./multimedia.nix
    ./office.nix
    ./virt.nix
  ];
}
