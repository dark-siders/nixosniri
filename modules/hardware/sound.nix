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

  #--- AirPlay: ВРЕМЕННО ОТКЛЮЧЕНО ---------------------------------------
  # Приёмник 192.168.88.12:7000 — AirPlay 2 (features бит 38, buffered
  # audio type 103), а PipeWire 1.6.6 умеет только none / RSA / auth_setup.
  # Синк появлялся, но при воспроизведении исчезал, а TCP уходил мимо
  # чтобы звук стабильно шёл на динамики ноутбука.
  #
  #services.pipewire.raopOpenFirewall = true;
  #
  #services.pipewire.extraConfig.pipewire."10-airplay-static" = {
  #  "context.modules" = [
  #    {
  #      name = "libpipewire-module-raop-sink";
  #      args = {
  #        "raop.ip" = "192.168.88.12";
  #        "raop.port" = 7000;
  #        "raop.name" = "Koto AirPlay";
  #        "raop.encryption.type" = "auth_setup";
  #      };
  #    }
  #  ];
  #};

hardware.enableAllFirmware = true;

}
