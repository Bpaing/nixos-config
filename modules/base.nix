# ~/nixos-config/modules/base.nix
{ config, pkgs, lib, ... }: {
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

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
    git
    vim
    htop
    ripgrep
    ungoogled-chromium
  ];

}
