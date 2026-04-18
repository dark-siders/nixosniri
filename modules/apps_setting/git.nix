{ pkgs, ... }:

{

programs.git = {
    enable = true;
    extraConfig = {
        user.name = "dark_siders";
        user.email = "dark_siders@test.ru";
        init.defaultBranch = "main";
    };

  };

 }

