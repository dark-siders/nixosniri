{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    virt-manager
    qemu_full
    OVMFFull
  ];
}
