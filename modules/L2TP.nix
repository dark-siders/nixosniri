{ pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    # NixOS теперь требует добавлять оба плагина в этот список
    plugins = [ 
      pkgs.networkmanager-l2tp 
      pkgs.networkmanager-strongswan 
    ];
  };

  # Создаем директорию для секретов (решает ошибку 'failed to connect')
  systemd.tmpfiles.rules = [
    "d /etc/ipsec.d 0700 root root -"
  ];

  # Настройка strongswan через файл
  environment.etc."strongswan.conf".text = ''
    charon {
      load_modular = no
      plugins {
        load = aes des sha1 sha2 md5 gmp random nonce x509 revocation hmac stroke kernel-netlink socket-default updown openssl
      }
    }
  '';

  # Прокидываем конфиг в NetworkManager
  systemd.services.NetworkManager.environment = {
    STRONGSWAN_CONF = "/etc/strongswan.conf";
  };

  # Службы должны быть в системе, но выключены (NM управляет ими сам)
  services.xl2tpd.enable = false;
  services.strongswan.enable = false;

  environment.systemPackages = with pkgs; [
    networkmanager-l2tp
    networkmanager-strongswan
    strongswan
    xl2tpd
  ];
}
