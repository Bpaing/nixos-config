# modules/core.nix
{ ... }:
{
  flake.modules.nixos.core = { config, lib, pkgs, ... }: {
    options.my.username = lib.mkOption {
      type = lib.types.str;
      default = "brendan";
      description = "Primary user account name.";
    };

    config = {
      # Nix settings
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
      nixpkgs.config.allowUnfree = true;

      # Home Manager global settings
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
      };

      # Bootloader
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      # Networking & Bluetooth
      networking.networkmanager.enable = true;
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

      # Time & Locale
      time.timeZone = "America/Los_Angeles";
      i18n.defaultLocale = "en_US.UTF-8";
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Desktop environment (X11 + SDDM + Plasma 6)
      services.xserver = {
        enable = true;
        xkb = {
          layout = "us";
          variant = "";
        };
      };
      services.displayManager.sddm.enable = true;
      services.desktopManager.plasma6.enable = true;

      # Printing & Audio
      services.printing.enable = true;
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      # Browsers & base packages
      programs.firefox.enable = true;
      programs.chromium = {
        enable = true;
        extraOpts = {
          "DefaultSearchProviderEnabled" = true;
          "DefaultSearchProviderName" = "Google";
          "DefaultSearchProviderKeyword" = "google.com";
          "DefaultSearchProviderSearchURL" = "https://www.google.com/search?q={searchTerms}";
        };
      };

      environment.systemPackages = with pkgs; [
        btop
      ];

      # Shared user account
      my.username = "brendan";
      users.users.${config.my.username} = {
        isNormalUser = true;
        description = "Brendan";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [
          kdePackages.kate
        ];
      };
    };
  };
}
