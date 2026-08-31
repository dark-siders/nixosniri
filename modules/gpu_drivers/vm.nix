{ ... }:

{
  # Virtio / базовая графика для VM
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];
}
