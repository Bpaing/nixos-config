# ./modules/home-manager/terminal/default.nix
{ config, lib, pkgs, ... }: {
  imports = [
    ./nvf.nix
    ./fastfetch.nix
    ./ghostty.nix
    ./tmux.nix
  ];
}
