{ lib, gpuType, ... }:

{
  imports = [
    (./. + "/${gpuType}.nix")
  ];
}
