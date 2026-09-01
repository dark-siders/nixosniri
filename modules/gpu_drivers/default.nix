{ lib, gpuType, ... }:


# gpuType берётся из hosts/*/meta.nix
  # Поддерживаемые значения: "amd" | "intel" | "nvidia" | "vm"
  # nvidia — экспериментально, автором не тестировалось (нет карты).
{
  imports = [
    (./. + "/${gpuType}.nix")
    ./programs.nix
    
  ];
}
