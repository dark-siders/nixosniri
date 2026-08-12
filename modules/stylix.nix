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
}

