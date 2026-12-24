{
  config,
  pkgs,
  lib,
  username,
  ...
}:

let
  cfg = config.my.autoLogin;
in
{
  options.my.autoLogin = {
    enable = lib.mkEnableOption "Enable automatic login";
  };

  config = {
    # -- Настройки пользователя
    programs.zsh.enable = true;

    users.users.${username} = {
      isNormalUser = true;
      description = username;
      extraGroups = [
        "networkmanager"
        "wheel"
        "storage"
        "disk"
        "plugdev"
        "libvirtd"
        "kvm"
        "video"
        "docker"
      ];
      shell = pkgs.zsh;
    };

    users.groups.video = { };

    # Автологин
    services.displayManager.autoLogin = lib.mkIf cfg.enable {
      enable = true;
      user = username;
    };

    services.displayManager.sddm = {
      enable = false;
      wayland.enable = true;
    };
  };
}
