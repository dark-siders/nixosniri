{ pkgs, ... }:

{

programs.git = {
    enable = true;
    settings = {
        user.name = "Dark_Siders";
        user.email = "emails@test.ru";
        init.defaultBranch = "main";
    };

  };

 }

