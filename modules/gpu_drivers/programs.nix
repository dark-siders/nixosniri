{
  config,
  pkgs,
  inputs,
  ...
}:
{

  environment.systemPackages = with pkgs; [

    dxvk
    vulkan-loader
    vulkan-validation-layers
    libGL
    libva
    libvdpau
    mesa
    mesa-demos
    virtualgl
    virtualglLib
  ];

}
