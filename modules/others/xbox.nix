{
  config,
  pkgs,
  inputs,
  ...
}:
{
  # 1. Разрешаем несвободные пакеты (для прошивки)
  nixpkgs.config.allowUnfree = true;

  # 2. Основная опция xone
  # В NixOS эта опция делает две вещи: добавляет правила udev и прошивку.
  hardware.xone.enable = true;

  # 3. Прямое добавление модуля в загрузку ядра
  # Мы используем текущие kernelPackages системы
  boot.extraModulePackages = [ config.boot.kernelPackages.xone ];

  # 4. Принудительная загрузка модуля при старте системы
  # Чтобы не делать modprobe вручную
  boot.kernelModules = [ "xone-dongle" ];

  # 5. Блэклист стандартного драйвера, чтобы он не "воровал" устройство
  boot.blacklistedKernelModules = [ "xpad" ];

  environment.systemPackages = with pkgs; [

    linuxKernel.packages.linux_zen.xone
  ];
}
