{config, pkgs, ...}:

{

      ## Настройка звука
  
#sound.enable = true;

  services.pulseaudio = {
    enable = false;  # Отключаем PulseAudio, если используем PipeWire
  };

  services.pipewire = {
	enable = true;
    	alsa.enable = true;
    	alsa.support32Bit = true;
    	pulse.enable = true;
    	jack.enable = true;
        wireplumber.enable = true;
          };

  #--- AirPlay: приёмник 192.168.88.12:7000 доступен только через WireGuard
  # (интерфейс home). mDNS multicast через туннель не ходит, поэтому
  # raop-discover его не найдёт — задаём RAOP-синк статически.
  services.pipewire.raopOpenFirewall = true;

  services.pipewire.extraConfig.pipewire."10-airplay-static" = {
    "context.modules" = [
      {
        name = "libpipewire-module-raop-sink";
        args = {
          raop.ip = "192.168.88.12";
          raop.port = 7000;
          raop.name = "Koto AirPlay";
          # Если приёмник потребует авторизацию — заменить на "RSA".
          raop.encryption.type = "none";
        };
      }
    ];
  };

hardware.enableAllFirmware = true;

}
