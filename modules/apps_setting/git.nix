{ pkgs, ... }:

{

programs.git = {
  enable = true;                    
  userName = "dark_siders";               
  userEmail = "dark_siders@test.ru";    
  extraConfig = {
    init.defaultBranch = "main";    
    };
};


  } 
