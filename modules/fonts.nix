{config, pkgs, ...}:

{
	fonts.packages = with pkgs; [
  	noto-fonts-cjk-sans
    font-awesome
	powerline-fonts

   	powerline-symbols
# (nerdfonts.override { fonts = [ "FiraCode" "Hack" ]; })
	jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    jetbrains-mono
    # nerd-fonts-symbols-only
	];

 }


