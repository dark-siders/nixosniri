{ config, pkgs, username, ... }:

{
  # Настройки Stylix для пользователя
  stylix.targets = {
      neovim.enable = false;
      firefox.enable = false;
  };

  imports = [
    ./modules/home-manager #default.nix
   ];

  home.stateVersion = "26.05";
}
