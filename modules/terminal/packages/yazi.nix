# ./modules/terminal/packages/yazi.nix
{ ... }:
{
  flake.modules.homeManager.yazi = { pkgs, ... }: {
    home.packages = with pkgs; [
      yazi
    ];
  };
}
