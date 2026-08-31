{ pkgs, ... }:

{

programs.git = {
    enable = true;
    settings = {
        user.name = "Your Name";
        user.email = "emails@test.ru";
        init.defaultBranch = "main";
    };

  };

 }

