{ pkgs, lib, ... }:
{
  stylix = {
    enable = true;
    image = null; # Set this to a path to an image file for the wallpaper
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark.yaml";
    polarity = "dark";

    targets = {
      console.enable = true;
      gtk.enable = true;
      gnome.enable = lib.mkForce false;
    };
  };
}
