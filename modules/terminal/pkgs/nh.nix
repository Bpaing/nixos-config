# ./modules/terminal/pkgs/nh.nix
{ ... }: {
  flake.modules.homeManager.nh = { ... }: {
    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep 5 --keep-since 30d --optimise";
      };
    };
  };
}
