# ./modules/terminal/packages/yazi.nix
{ ... }: {
  flake.modules.homeManager.yazi = { ... }: {
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
