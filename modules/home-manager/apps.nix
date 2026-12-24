{ pkgs, ... }:

{
  # GUI-приложения и настройщики тем (пользовательские)
  home.packages = with pkgs; [
    nautilus
    dconf-editor
    gnome-disk-utility
    gnome-themes-extra
    gnome-tweaks
    adw-gtk3
    gtk4
    nwg-look
    qt6Packages.qt6ct
    kdePackages.qtstyleplugin-kvantum
  ];
}
