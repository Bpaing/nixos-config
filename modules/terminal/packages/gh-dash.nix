# ./modules/terminal/packages/gh-dash.nix
{ ... }:
{
  flake.modules.homeManager.gh-dash = { pkgs, ... }: {
    home.packages = with pkgs; [
      gh-dash
    ];
  };
}
