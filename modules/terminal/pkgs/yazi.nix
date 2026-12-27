# ./modules/terminal/pkgs/yazi.nix
{ ... }: {
  flake.modules.homeManager.yazi = { ... }: {
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
