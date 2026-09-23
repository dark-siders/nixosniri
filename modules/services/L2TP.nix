{ pkgs, ... }:

let
  # strongSwan 6.1.0 собран без поддержки IKEv1 (нужен для L2TP/IPsec),
  # поэтому пересобираем его с явным флагом --enable-ikev1
  strongswanWithIKEv1 = pkgs.strongswan.overrideAttrs (old: {
    configureFlags = old.configureFlags ++ [ "--enable-ikev1" ];
  });
  # В nm-l2tp зашит абсолютный путь к ipsec, поэтому пересобираем плагин под наш strongswan
  networkmanagerL2TP = pkgs.networkmanager-l2tp.override { strongswan = strongswanWithIKEv1; };
in
{
  networking.networkmanager = {
    enable = true;
    # NixOS теперь требует добавлять оба плагина в этот список
    plugins = [ 
      networkmanagerL2TP 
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
    networkmanagerL2TP
    networkmanager-strongswan
    strongswanWithIKEv1
    xl2tpd
  ];
}
