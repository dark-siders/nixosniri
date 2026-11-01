{ lib, config, ... }:

{
  options.my.ssh.enable = lib.mkEnableOption "OpenSSH server";

  config = lib.mkIf config.my.ssh.enable {
    services.openssh = {
      enable = false;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = true;  # лучше потом перейти на ключи
      };
    };

    # при необходимости открой порт явно:
    # networking.firewall.allowedTCPPorts = [ 22 ];
  };
}
