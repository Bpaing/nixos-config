# ./modules/terminal/packages/ghostty.nix
{ ... }:
{
  flake.modules.homeManager.ghostty = { pkgs, ... }: {
    home.packages = with pkgs; [
      ghostty
    ];
  };
}
