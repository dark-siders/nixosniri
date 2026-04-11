{config, pkgs, ...}:
{
    environment.systemPackages = with pkgs;  [
     ## icons
    gruvbox-dark-icons-gtk
    papirus-icon-theme
    gruvbox-plus-icons
     ## themes
    gruvbox-dark-gtk
    gruvbox-gtk-theme
    orchis-theme 
    ];


# programs.dconf.enable = true;
environment.variables = {
    GTK_ICONS_THEME = "Gruvbox-Dark";
    GTK_THEME = "Gruvbox-Plus-Dark";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QT_STYLE_OVERRIDE = "Gruvbox-Plus-Dark";

};

services.xserver.enable = true;


} ## end Config File
