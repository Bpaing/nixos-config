# ./modules/nixos/base.nix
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

  # default packages shared across all hosts
  environment.systemPackages = with pkgs; [
    git
    vim
    htop
    ripgrep
    ungoogled-chromium
  ];
}
