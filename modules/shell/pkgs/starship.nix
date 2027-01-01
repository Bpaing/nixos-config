# ./modules/shell/pkgs/starship.nix
{ ... }: {
  flake.modules.nixos.starship = { config, ... }: {
    home-manager.users.${config.my.username} = {
      programs.starship = {
        enable = true;
        enableZshIntegration = true;
      };
    };
  };
}

