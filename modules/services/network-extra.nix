{ lib, config, ... }:

{
  # Опциональные сетевые штуки.
  # По умолчанию ничего агрессивного не включаем.

  # Wi‑Fi через wpa_supplicant (обычно не нужно — есть NetworkManager)
  # networking.wireless.enable = true;

  # Proxy
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Firewall — в NixOS по умолчанию включён.
  # networking.firewall.enable = false;  # только если точно нужно
  # networking.firewall.allowedTCPPorts = [ 80 443 ];
  # networking.firewall.allowedUDPPorts = [ ... ];

  # Пример: порты KDE Connect (если не через модуль)
  # networking.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
  # networking.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
}
