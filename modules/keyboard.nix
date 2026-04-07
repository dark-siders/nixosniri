{config, pkgs, ...}:
{

   # --- Управление раскладкой клавиатуры 
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

}
