{ pkgs, ... }:

{
  # Установка необходимых пакетов для Gruvbox
  home.packages = with pkgs; [
    gruvbox-gtk-theme
    gruvbox-plus-icons
    capitaine-cursors
  ];


  home.sessionVariables = {
      ## Flatpak theme
# GTK_THEME = "Gruvbox-Dark";
  XCURSOR_THEME = "capitaine-cursors";
# QT_QPA_PLATFORMTHEME = "gtk3";

  };
  # Настройка GTK
  gtk = {
    enable = true;
    
    theme = {
      name = "Gruvbox-Dark"; # Темная версия Gruvbox
      # name = "adw-gtk3-dark"; # Темная версия Gruvbox
      package = pkgs.gruvbox-gtk-theme;
    };



    iconTheme = {
      name = "Gruvbox-Plus-Dark";
      package = pkgs.gruvbox-plus-icons;
    };

    cursorTheme = {
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
      size = 24;
    };

    # Настройки для GTK2
    gtk2.extraConfig = "gtk-application-prefer-dark-theme = 1";
    
    # Настройки для GTK3 и GTK4
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # Принудительная активация темного режима в системных настройках (для libadwaita/GTK4)
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      cursor-theme = "capitaine-cursors";
    };
  };

  # Настройка Qt приложений, чтобы они использовали GTK тему
  qt = {
    enable = true;
    # platformTheme.name = "gtk";
    style.name = "adwaita-dark";
  };
}
