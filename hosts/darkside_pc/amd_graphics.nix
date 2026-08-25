{config, pkgs,...}:

{
     # Для Графики AMD
hardware.graphics = {
    enable = true;
    enable32Bit = true;

};

services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке



}
