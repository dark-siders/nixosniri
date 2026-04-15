{pkgs, ...}:
{
    environments.system.Packages = with pkgs; [
# Игровые Лаунчены и софт ддля адекватной работы графики 
    lutris
    heroic
    steam
    corectrl
    libpulseaudio
    amdvlk
    linuxKernel.packages.linux_zen.xone # Подключение рессивера геймпада XBOX


 

 # Для Графики AMD
hardware.graphics.enable = true;
# Необходимо отключить для адекватной работы драйверов в виртуалке
services.xserver.videoDrivers = [ "amdgpu" ]; 

}
