{ config, pkgs, ... }:

{

  services.printing.enable = true;

  # Автоматическое обнаружение принтеров в локальной сети
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Если у вас принтер HP, добавьте hplip
  # services.printing.drivers = [ pkgs.hplipWithPlugin ];

  environment.systemPackages = with pkgs; [
    system-config-printer
  ];

}
