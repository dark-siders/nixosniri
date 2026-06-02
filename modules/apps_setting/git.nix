{ pkgs, ... }:

{

programs.git = {
    enable = true;
    settings = {
        user.name = "dark_siders";
        user.email = "dark_siders@test.ru";
        init.defaultBranch = "main";
    };

  };

 }

