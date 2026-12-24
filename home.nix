{
  config,
  pkgs,
  username,
  ...
}:

{

  my.dotfiles.enable = true;
  # при необходимости:
  # my.dotfiles.repoPath = "/home/YourUser/nixosniri";
  imports = [
    ./modules/home-manager # default.nix
  ];

  # Настройки Stylix для пользователя
  stylix.targets = {
    neovim.enable = false;
    firefox.enable = false;
  };

  home.stateVersion = "26.05";
}
