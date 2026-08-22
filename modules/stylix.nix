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
  substituters = [
    "https://stylix.cachix.org"
  ];
  trusted-public-keys = [
    "stylix.cachix.org-1:8AGFChM2A3RBsByP2y2kU0953a99L51jInJ5IypUuEE="
  ];
};

}

