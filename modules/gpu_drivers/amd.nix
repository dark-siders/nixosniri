{config, pkgs,...}:

{
     # Для Графики AMD
hardware.graphics = {
    enable = true;
    enable32Bit = true;

    # extraPackages = with pkgs; [
    #   rocmPackages.clr.icd
    # ];    
    # extraPackages32 = with pkgs; [
    #   driversi686Linux.amdvlk
    # ];
};

services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке



}
