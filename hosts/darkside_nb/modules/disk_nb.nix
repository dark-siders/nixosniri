{
  config,
  pkgs,
  lib,
  ...
}:

{

  options.my.disk.enable = lib.mkEnableOption "Use custom disk layout from this repo";

  config = lib.mkIf config.my.disk.enable {
    ########## --- Подключение Дисков ---

    #NASS
    fileSystems."/home/darkside/Synology" = {
      device = "//192.168.88.73/darkside";
      fsType = "cifs";
      options = [
        "credentials=/etc/nixos/smb-sec"
        # "noauto"
        "nofail"
        "x-system.automount"
        "x-system.device-timeout=5s"
        "rw"
        "uid=1000" # Укажите UID нужного пользователя
        "gid=1000" # Укажите GID нужной группы
        "file_mode=0770" # Установите права на файлы
        "dir_mode=0770" # Установите права на директории
      ];
    };

    environment.etc."tmpfiles.d/home-disks.conf".text = ''

      d /home/darkside/Synology 0770 darkside users -
    '';
  };
}
