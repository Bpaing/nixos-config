# ./modules/terminal/packages/tmux.nix
{ ... }:
{
  flake.modules.homeManager.tmux = { pkgs, ... }: {
    home.packages = with pkgs; [
      tmux
    ];
  };
}
