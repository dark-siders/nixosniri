{ config, pkgs, username, ... }:

{

 imports = [
    ./modules/home-manager #default.nix
   ];

 # Настройки Stylix для пользователя
  stylix.targets = {
      neovim.enable = false;
      firefox.enable = false;
  };

  home.stateVersion = "26.05";
}
