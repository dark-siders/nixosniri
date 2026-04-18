{config, pkgs, ...}:

{
	fonts.packages = with pkgs; [
  	noto-fonts-cjk-sans
    font-awesome
	powerline-fonts
   	powerline-symbols
	jetbrains-mono
    iosevka
    noto-fonts
    noto-fonts-color-emoji
    jetbrains-mono
    nerd-fonts.symbols-only
	];

 }


