# modules/hosts/laptop/configuration.nix
{ self, inputs, ... }:
let
  inherit (self.modules) nixos homeManager;
in
{
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      ./_files/hardware-configuration.nix
      inputs.nixos-hardware.nixosModules.framework-13-7040-amd
      inputs.home-manager.nixosModules.home-manager

      nixos.core
      nixos.backup
      nixos.entertainment
      # nixos.gaming
      # nixos.hhkb

      ({ config, ... }: {
        networking.hostName = "BPFW2726";
        system.stateVersion = "25.11";

        # Laptop-specific hardware services
        services.fprintd.enable = true;
        services.fwupd.enable = true;
        services.libinput.touchpad.naturalScrolling = true;

        home-manager.users.${config.my.username}.imports = [
          homeManager.base
          ./_files/home.nix

          homeManager.notes
          homeManager.bitwarden
          homeManager.entertainment
          # homeManager._3dprint

          # terminal/
          homeManager.nvf
          homeManager.ghostty
          homeManager.fastfetch
          homeManager.tmux
        ];
      })
    ];
  };
}

/*
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./_hardware/hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "BPFW2726"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Select internationalisation properties.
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

  # Enable the X11 windowing system
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewires
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  users.users.brendan = {
    isNormalUser = true;
    description = "Brendan";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  environment.systemPackages = with pkgs; [
  ];

  system.stateVersion = "25.11";

  services.fprintd.enable = true; # Fingerprint reader
  services.fwupd.enable = true; # Enable fwupd for Framework BIOS updates

  # Toggle nixos modules here.
  my.bundles = {
    #hhkb.enable = true;
    #gaming.enable = true;
    backup.enable = true;
    entertainment.enable = true;
  };

  # Toggle home-manager modules here.
  home-manager.users.${config.my.username}.my.bundles = {
    notes.enable = true;
    bitwarden.enable = true;
    #_3dprint.enable = true;
  };

  # username
  my.username = "brendan";
}
*/
