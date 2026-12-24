{ config, pkgs, ... }:

{

  programs.virt-manager.enable = true;
  hardware.graphics.enable = true; # Mesa
  services.spice-vdagentd.enable = true; # Драйвера для virt-manager

  virtualisation.libvirtd = {
    enable = true;
    onBoot = "start"; # обязательный запуск сетевой карты NAT
  };

  networking.firewall.trustedInterfaces = [ "virbr0" ];
  # virtualisation.libvirtd.allowedBridges = [  "virbr0" "br0"  "enp2s0f0u1c2" ]; # Разрешение проброса сетевухи в вирткалку
  virtualisation.docker.enable = true;
}
