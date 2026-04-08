{config, pkgs, ...}:

{
    programs.zsh =  {
        enable = true;
        autosuggestions.enable = true;
        syntaxHighlighting.enable = true;
    ##p10k
            plugins = [
                {
            name = "powerlevel10k";
            src = pkgs.zsh-powerlel10k; 
            file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
            }
        ];
        shellAliases = {
            cls = "clear";
            ls = "lsd";
            yt = "cd /home/darkside/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";

        }; ## End Aliases

        ohMyZsh = {
            enable = true;
            theme = "powerlevel10k/powerlevel10k";
            plugins = ["git" "docker" "z" "fzf" "history"];
       
       };  #End Omz Plugins
                        }
        # ];
       }; 

    initContent = '' 
    [[ -f ~/.p10k.zsh]] && source ~/.p10k.zsh
    '';
        
    };

    }


