{ config, pkgs, ... }:

{
  # Kernel parameters для корректной работы Intel Audio / HDMI
  boot.kernelParams = [
    # Возвращаем стандартный HDA драйвер, который корректно видит HDMI на Comet Lake
    "snd_intel_dspcfg.dsp_driver=1"
    
    # Включаем Silent Stream, чтобы HDMI-аудио не "засыпало" и не заикалось при старте
    "snd_hda_codec_hdmi.enable_silent_stream=1"
    
    # Отключаем агрессивное энергосбережение аудиочипа
    "snd_hda_intel.power_save=0"
  ];

  # Включаем закрытые прошивки (необходимы для i915 и аудио-кодеков)
  hardware.enableAllFirmware = true;

  # Ранняя загрузка видеодрайвера
  boot.initrd.kernelModules = [ "i915" ];

  # Настройка графики и аппаратного декодирования (VA-API)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver   # Современный драйвер для Broadwell+ (iHD)
      libvdpau-va-gl
    ];
  };

  # Опционально: убедитесь, что включен Sound Server (PipeWire)
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
