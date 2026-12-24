{
  config,
  pkgs,
  inputs,
  ...
}:
{

  environment.systemPackages = with pkgs; [

    pavucontrol
    wireplumber
    pipewire
    blueman
    udisks2
    gvfs
    cifs-utils
    qdiskinfo
    parted
    cinnamon-translations
  ];

}
