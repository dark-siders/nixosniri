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
hardware.enableAllFirmware = true;

}
