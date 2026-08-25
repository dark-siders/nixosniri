{ config, pkgs, ... }:

{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # Опционально: оптимизация стора (убирает дубликаты)
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
