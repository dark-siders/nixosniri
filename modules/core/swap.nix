{ config, pkgs, ... }:

{
  # Создаем swap-файл на 8 ГБ (выбери размер в зависимости от RAM)
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8 * 1024; # Размер в МБ (8 ГБ)
    }
  ];
  zramSwap.enable = true;
}
