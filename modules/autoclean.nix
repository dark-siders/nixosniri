{ config, pkgs, ... }:

{
  nix.gc = {
    automatic = true;

    # Раз в неделю
    dates = "weekly";

    # Удалять всё старше 7 дней
    options = "--delete-older-than 7d";
  };

  # Опционально: оптимизация стора (убирает дубликаты)
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
