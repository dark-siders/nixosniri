{ pkgs, ... }:

{
  # Включаем поддержку NetworkManager
  networking.networkmanager = {
    enable = true;
    # Добавляем плагины для VPN
    packages = with pkgs; [
      networkmanager-l2tp # Сам плагин L2TP
    ];
  };

  # Для работы IPsec также необходим запуск службы xl2tpd и strongswan
  services.strongswan.enable = true;
  services.xl2tpd.enable = true;
}

