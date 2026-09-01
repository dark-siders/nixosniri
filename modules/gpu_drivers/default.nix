{ lib, gpuType, ... }:

{
  imports = [
    (./. + "/${gpuType}.nix")
    ./programs.nix
    
  ];
}
