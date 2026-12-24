{ config, pkgs, ... }:

{
  fonts.packages = with pkgs; [
    noto-fonts-cjk-sans
    font-awesome
    powerline-fonts
    powerline-symbols
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    iosevka
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.symbols-only
    liberation_ttf
    dejavu_fonts
  ];

}
