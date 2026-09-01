
# ⚠ NVIDIA — НЕ ТЕСТИРОВАЛОСЬ
# Конфиг ориентирован на AMD (и частично Intel).
# Модуль оставлен как базовый шаблон.
# Работа на реальном железе NVIDIA автором не проверялась и проверяться не будет.
# Используй на свой страх и риск. Возможны проблемы с Wayland/Niri, portal'ами, power management и т.д.


{ pkgs, config, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    open = false;                    # true для open-kernel module
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
