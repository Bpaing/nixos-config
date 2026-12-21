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
  services.blueman.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    htop
    ripgrep
  ];
}
