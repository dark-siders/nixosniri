{ pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    plugins = [ pkgs.networkmanager-l2tp ];
  };

  # Отключаем модульный include, который ломается, и 
  # прописываем жесткие пути к плагинам
  environment.etc."strongswan.conf".text = ''
    charon {
      load_modular = no
      # Указываем, где лежат сами .so файлы плагинов
      plugins {
        load = aes des sha1 sha2 md5 gmp random nonce x509 revocation hmac stroke kernel-netlink socket-default updown openssl
      }
    }
  '';

  # Чтобы charon нашел библиотеки плагинов, нам нужно прокинуть их в PATH или окружение
  systemd.services.NetworkManager.environment = {
    STRONGSWAN_CONF = "/etc/strongswan.conf";
    # Добавляем путь к плагинам прямо в переменную загрузчика
    LD_LIBRARY_PATH = "${pkgs.strongswan}/lib/ipsec/plugins";
  };

  services.xl2tpd.enable = false;
  services.strongswan.enable = false;

  environment.systemPackages = with pkgs; [
    networkmanager-l2tp
    strongswan
    xl2tpd
  ];
}

