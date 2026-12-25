# ./modules/home-manager/home.nix

# This home.nix file contains shared settings across all hosts.
# Host-specific configurations ~./hosts/[hostname]/home.nix

{ inputs, pkgs, ... }: {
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

    kwin.nightLight = {
      enable = true;
      mode = "automatic";
      temperature = {
        day = 6500;
        night = 3000;
      };
      transitionTime = 30; # minutes
    };

    configFile = {
      "plasma-localerc" = {
        Formats = {
          LANG = "en_US.UTF-8";
          LC_TIME = "en_GB.UTF-8";
        };
      };
    };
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

  home.packages = [
    inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}

