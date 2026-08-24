{ pkgs, lib, inputs, ... }:

{
  stylix = {
    enable = true;
    image = ../pic/Bowser.jpg; # Заглушка для первой сборки 
    
    # Берутся готовые файлы без фазы компиляции и IFD:
    # base16Scheme = "${inputs.base16-schemes}/base16/gruvbox-dark.yaml";

    polarity = "dark";

    targets = {
      console.enable = true;
      gtk.enable = false;
      gnome.enable = lib.mkForce false;
      qt.enable =  true;
      qt.platform = "qtct";
    };
  };


}

