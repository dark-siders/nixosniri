{ pkgs, lib, inputs, ... }:

{
  stylix = {
    enable = true;
    image = null;
    
    # Берутся готовые файлы без фазы компиляции и IFD:
    base16Scheme = "${inputs.base16-schemes}/base16/gruvbox-dark.yaml";

    polarity = "dark";

    targets = {
      console.enable = true;
      gtk.enable = true;
      gnome.enable = lib.mkForce false;
    };
  };


  nix.settings = {
  substituters = [ "https://stylix.cachix.org" ];
  trusted-public-keys = [ "stylix.cachix.org-1:1AALA3Xv9/qL9E9S2O8S9S8S9S8=" ];
};
}

