{config, pkgs, inputs, ...}:

{

environment.systemPackages = with pkgs; [
wget 
git 
curl 
mosh 
nh
zsh 
starship 
fastfetch 
ripgrep
lsd 
bat 
tree
less
tldr
zoxide
fzf
jq
neovim
micro
htop
ncdu
brightnessctl
pass 
gnupg
zip
unzip
libnotify
ghostty
kitty
gnumake
gcc
libmtp
go-mtpfs
android-tools
gzip
];

}
