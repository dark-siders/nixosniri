{pkgs, ...}:

{

programs.ghostty = {
enable = true;
settings = {
theme = "Gruvbox Dark";

term = "xterm-256color";

background-opacity = 0.8;
gtk-titlebar = true;
font-size =  12;
font-family = "JetBrains Mono";
window-decoration = false;
    }; ## end settings Ghostty
        }; ## end programs.ghostty

} ## end Config File
