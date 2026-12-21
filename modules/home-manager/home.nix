# ./modules/home-manager/home.nix

# This home.nix file contains shared settings across all hosts.
# Host-specific configurations ~./hosts/[hostname]/home.nix

{ inputs, ... }: {
  home.stateVersion = "25.11";

  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];

  # System settings
  programs.plasma = {
    enable = true;

    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
      colorScheme = "BreezeDark";
      iconTheme = "breeze-dark";
      cursor = {
        theme = "Breeze_Light";
        size = 24;
      };
    };
  };

  programs.plasma.kwin.nightLight = {
    enable = true;
    mode = "automatic";
    temperature = {
      day = 6500;
      night = 3500;
    };
    transitionTime = 30; # minutes
  };


  # Git
  programs.git = {
    enable = true;
    settings = {
      user.name = "Bpaing";
      user.email = "brendanpaing@gmail.com";
      init.defaultBranch = "main";
    };
  };

  # Hyprland
  wayland.windowManager.hyprland.systemd.enable = false;
}

