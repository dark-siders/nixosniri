{config, pkgs, ...}:

{

    environment.systemPackages = with pkgs; [
  (quickshell.override {
    Wayland = true;
    # withNiri = true;
  })


]; 
}
