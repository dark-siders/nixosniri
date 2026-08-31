{ config, pkgs, ... }:

{
  # Передаем параметры модулям через корректный синтаксис boot.kernelParams
  boot.kernelParams = [
    # Включаем HDMI-аудио в видеодрайвере Intel
    "i915.enable_audio=1"
    
    # Использование SOF DSP для Dell 10th Gen
    "snd_intel_dspcfg.dsp_driver=3"
    
    # Включаем Silent Stream для HDMI
    "snd_hda_codec_hdmi.enable_silent_stream=1"
  ];

  # Обязательные прошивки для GPU и SOF DSP
  hardware.enableAllFirmware = true;
  hardware.firmware = [ pkgs.sof-firmware ];

  # Ранняя загрузка i915
  boot.initrd.kernelModules = [ "i915" ];

  # Графика + аппаратное ускорение
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
      libvdpau-va-gl
      vpl-gpu-rt
    ];
  };

  # PipeWire с поддержкой WirePlumber
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  environment.systemPackages = with pkgs; [
    alsa-ucm-conf
    pavucontrol
  ];
}
