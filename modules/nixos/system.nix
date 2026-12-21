# ./modules/nixos/system.nix

# Use this file for default settings and packages shared across all hosts.

{ config, pkgs, lib, ... }: {
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enable bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  # Hyprland
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
  xdg.portal = {
  enable = true;
  extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  };


  environment.systemPackages = with pkgs; [
    vim
    htop
    ripgrep
    vivaldi
  ];
}
