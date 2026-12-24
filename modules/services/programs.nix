{
  config,
  pkgs,
  inputs,
  ...
}:
{

  environment.systemPackages = with pkgs; [
    virt-manager
    libvirt
    qemu_full
    OVMFFull
    networkmanagerapplet
    networkmanager-l2tp
    xl2tpd
    libreswan
    strongswan
    wireguard-tools

  ];
}
