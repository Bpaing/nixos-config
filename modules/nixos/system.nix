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

  environment.systemPackages = with pkgs; [
    neovim
    btop
    fastfetch
    ghostty
    tmux

    ungoogled-chromium
  ];

  programs.chromium = {
    enable = true;
    extraOpts = {
      "DefaultSearchProviderEnabled" = true;
      "DefaultSearchProviderName" = "Google";
      "DefaultSearchProviderKeyword" = "google.com";
      "DefaultSearchProviderSearchURL" = "https://www.google.com/search?q={searchTerms}";
    };
  };
}
