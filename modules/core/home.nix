# ./modules/core/home.nix
{ ... }: {
  flake.modules.homeManager.base = { pkgs, ... }: {
    home.stateVersion = "27.05";

    # Git
    programs.git = {
      enable = true;
      settings = {
        user.name = "Bpaing";
        user.email = "brendanpaing@gmail.com";
        init.defaultBranch = "main";
      };
    };
  };
}
