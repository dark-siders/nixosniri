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
    	# jack.enable = true;  # устарело в 26.11: глобальный LD_LIBRARY_PATH.
    	# При необходимости запускать JACK-приложения через `pw-jack <app>`.
        wireplumber.enable = true;
          };

  #--- AirPlay ----------------------------------------------------------
  # Приёмник AirPlay 1 (shairport-sync-mini) на Станции Миди: 5000/tcp.
  # PipeWire 1.6.6 умеет только классический RAOP, поэтому AirPlay 2
  # (station-airplay на 7000) как вывод не используется.
  services.pipewire.raopOpenFirewall = true;

  services.pipewire.extraConfig.pipewire."10-airplay-static" = {
    "context.modules" = [
      {
        name = "libpipewire-module-raop-sink";
        args = {
          "raop.ip" = "192.168.88.12";
          "raop.port" = 5000;
          "raop.name" = "Koto AirPlay";
          "raop.encryption.type" = "none";
        };
      }
    ];
  };

hardware.enableAllFirmware = true;

}
