{ pkgs, lib, ... }:

{
  # Это гарантирует, что даже если где-то в недрах системы есть битый конфиг гнома,
  # мы создаем "пустышку" для этой опции, чтобы сборка не падала.
  options.services.displayManager.generic = lib.mkOption {
    type = lib.types.anything;
    default = {};
  };

  config = {
    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
      
      # Путь в кавычках
      image = "/home/darkside/darkside_wallpapers/wp.png"; 

      # targets.systemd-boot.enable = true;
      # targets.console.enable = true;
      
      # Отключаем проблемные цели, чтобы не вылетало generic
      # targets.gnome.enable = false;
      # targets.lightdm.enable = false;

      fonts.monospace = {
        package = (pkgs.nerdfonts.override { fonts = [ "JetBrainsMono" ]; });
        name = "JetBrainsMono Nerd Font Mono";
      };
    };

    # boot.loader.systemd-boot.enable = true;
    # boot.loader.efi.canTouchEfiVariables = true;
  };
}
