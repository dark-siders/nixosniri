{pkgs, ...}:
{
    environments.system.Packages = with pkgs; [
    lutris
    heroic
    steam
    corectrl
    libpulseaudio
    amdvlk
    ];


 # Для Графики AMD
hardware.graphics.enable = true;
# Необходимо отключить для адекватной работы драйверов в виртуалке
services.xserver.videoDrivers = [ "amdgpu" ]; 

}
