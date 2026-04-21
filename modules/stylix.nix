{ pkgs,lib, ... }:
{
 stylix = {
autoEnable = false;
targets  = {
    # systemd-boot-theme.enable = true;
    console.enable =  true;
    gtk.enable = true;
}; #end targets



    # Файл wp.png должен лежать в той же папке, что и этот stylix.nix
    # image = ./wp.png; 
    
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    polarity = "dark";

      };

  # Загрузчик (проверь, чтобы не дублировалось в configuration.nix)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
