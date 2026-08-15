{ config, pkgs, ... }:

{
  # --- Intel-специфичные настройки (только для ноутбука) ---

  # Kernel parameters для SOF + HDMI audio на Intel
  boot.kernelParams = [
    # Принудительно включаем драйвер SOF вместо старого hda_intel
    "snd_intel_dspcfg.dsp_driver=3"
    # Кооперация аудио-драйвера с i915 для HDMI
    "snd_hda_codec_hdmi.enable_silent_stream=1"
    # Отключаем энергосбережение, чтобы порты не засыпали
    "snd_hda_intel.power_save=0"
  ];

  # Прошивки (нужны для встроенной Intel-графики и SOF)
  hardware.enableAllFirmware = true;
  hardware.firmware = [ pkgs.sof-firmware ];

  # Явно грузим i915 в initrd
  boot.initrd.kernelModules = [ "i915" ];

  # Графика + VA-API / media drivers
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
      # при желании можно добавить:
      # intel-compute-runtime
      # vpl-gpu-rt
    ];
  };
}
