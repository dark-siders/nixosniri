{config, pkgs, ...}:

{
    
  # -- Настройки пользователя
 programs.zsh = {
    enable = true;
};

  users.users.darkside = {
    isNormalUser = true;
    description = "darkside";
    extraGroups = [ "networkmanager" "wheel" "storage" "disk" "plugdev" "libvirtd" "kvm" "video" ];
    packages = with pkgs; [];
    shell = pkgs.zsh;  #Включение ZSH По умолчанию


  };

# АВТОЛОГИН

services.displayManager.sddm = {
  enable = false;
  wayland.enable = true;

};

# services.xserver.displayManager.lightdm.greeter.enable = true;


services.displayManager.defaultSession = "niri";

#Автологин без Юзер манагера
services.displayManager.autoLogin = {
  enable = true;
  user = "darkside";
};

 users.groups.video = {};
#Група видео для пользователя чтоб яркостью на ноуте управлять
}
