{ pkgs, ... }:

{

    services.xserver.deskopManager.gnome.enable = false;
  stylix = {
    enable = true;
    # Путь к схеме Gruvbox через переменную
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    
    # Включаем оформление загрузчика
    targets.systemd-boot.enable = true;

    # ОШИБКА БЫЛА ТУТ: Абсолютный путь ОБЯЗАТЕЛЬНО в кавычках
    image = "/home/darkside/darkside_wallpapers/wp.png"; 

    cursor.package = pkgs.bibata-cursors;
    cursor.name = "Bibata-Modern-Ice";

    fonts = {
      monospace = {
        package = (pkgs.nerdfonts.override { fonts = [ "JetBrainsMono" ]; });
        name = "JetBrainsMono Nerd Font Mono";
      };
    };
  };

  # Включаем сам загрузчик (без лишних аттрибутов внутри)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}

