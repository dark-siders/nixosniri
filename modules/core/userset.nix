{config, pkgs, username, ...}:

{
    
  # -- Настройки пользователя
 programs.zsh = {
    enable = true;
};

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [ "networkmanager" "wheel" "storage" "disk" "plugdev" "libvirtd" "kvm" "video" ];
    packages = with pkgs; [];
    shell = pkgs.zsh;  #Включение ZSH По умолчанию

  };

# АВТОЛОГИН

services.displayManager.sddm = {
  enable = false;  
  wayland.enable = true;

};



#Автологин без Юзер манагера
services.displayManager.autoLogin = {
  enable = true; # false для включения логин менеджера
  user = username;
};

 users.groups.video = {};
#Група видео для пользователя чтоб яркостью на ноуте управлять
}
