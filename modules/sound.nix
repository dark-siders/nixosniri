{config, pkgs, ...}:

{

      ## Настройка звука
  
#sound.enable = true;

  hardware.pulseaudio = {
    enable = false;  # Отключаем PulseAudio, если используем PipeWire
  };

  services.pipewire = {
	enable = true;
    	alsa.enable = true;
    	alsa.support32Bit = true;
    	pulse.enable = true;
    	jack.enable = true;
  };

}
