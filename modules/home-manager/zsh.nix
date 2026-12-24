{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.my.zsh.extraAliases = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = "Extra shell aliases (host-specific)";
  };

  config = {
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        nrt = "sudo nixos-rebuild test";
        nrs = "sudo nixos-rebuild switch";
        nrb = "sudo nixos-rebuild boot";
        record = "wf-recorder --audio --file=recording_with_audio.mp4";
        cls = "clear";
        ls = "lsd";
        yt_music = "yt-dlp -x --audio-format flac";
        gs = "git status";
        mirrors = "--option substituters";
      }
      // config.my.zsh.extraAliases;

      initContent = ''
        eval "$(starship init zsh)"
        export STARSHIP_CONFIG=~/.config/starship/gruvbox.toml
      '';

      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
          "docker"
          "z"
          "fzf"
          "history"
        ];
      };
    };

    home.packages = [
      pkgs.lsd
      pkgs.yt-dlp
    ];
  };
}
