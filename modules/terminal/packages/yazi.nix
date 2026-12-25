# ./modules/terminal/packages/yazi.nix
{ ... }:
{
  flake.modules.homeManager.yazi = { pkgs, ... }: {
    programs.yazi = {
      enable = true;
      enableBashIntegration = true;
    };
  };
}
