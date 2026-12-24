{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.ollama = {
    enable = true;

    # Для RX 580 самый стабильный вариант — Vulkan
    package = pkgs.ollama-cpu;
    # package = pkgs.ollama-vulkan;

    # Можно оставить localhost, или открыть наружу
    # host = "0.0.0.0";
    # openFirewall = true;

    loadModels = [
      # Основная рабочая лошадка (хорошо использует 8 ГБ VRAM + ОЗУ)
      "qwen2.5:14b"

      # Быстрая модель полностью на GPU
      "llama3.2:3b"
      # "qwen2.5:7b"

      # Более тяжёлая (будет уходить в ОЗУ)
      # "qwen2.5:32b"
      # "deepseek-r1:14b"
    ];

    # Держать MoE-экспертов первых N слоёв в ОЗУ (llama-server --n-cpu-moe).
    # Даёт эффект только при GPU-бэкенде (vulkan/rocm); на ollama-cpu игнорируется.
    environmentVariables = {
      LLAMA_ARG_N_CPU_MOE = "40";
    };
  };

  hardware.graphics = {
    enable = true;
  };

  boot.initrd.kernelModules = [ "amdgpu" ];
}
