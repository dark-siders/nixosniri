{ pkgs, ... }:

{
  # Установка курсоров и иконок (Stylix ими не управляет)
  home.packages = with pkgs; [
    capitaine-cursors
    gruvbox-plus-icons
    gruvbox-dark-icons-gtk
  ];

  home.sessionVariables = {
    XCURSOR_THEME = "capitaine-cursors";
  };

  # Настройка GTK
  gtk = {
    enable = true;

    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons;
    };
    
    cursorTheme = {
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
      size = 24;
    };
  };

  # Настройка курсоров и темы в системных настройках
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      cursor-theme = "capitaine-cursors";
    };
  };
}
