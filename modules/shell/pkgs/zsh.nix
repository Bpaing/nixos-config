# ./modules/shell/pkgs/zsh.nix
{ ... }: {
  flake.modules.nixos.zsh = { config, pkgs, ... } : {
    programs.zsh.enable = true;

    users.users.${config.my.username}.shell = pkgs.zsh;

    home-manager.users.${config.my.username} = {
      programs.zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;

        history = {
          ignoreDups = true;
          ignoreAllDups = true;
          ignoreSpace = true;
          share = true;
        };
      };
    };
  };
}

