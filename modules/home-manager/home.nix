# ./modules/home-manager/home.nix

# This home.nix file contains shared settings across all hosts.
# Host-specific configurations ~./hosts/[hostname]/home.nix

{ config, pkgs, ... }: {

  home.stateVersion = "25.11";
}
