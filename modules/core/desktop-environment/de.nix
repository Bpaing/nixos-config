# ./modules/desktop-environment/de.nix
{ self, ... }:
let
  inherit (self.modules) nixos homeManager;
in {
  flake.modules.nixos.desktop-environment = { pkgs, config, ... }: {
    imports = [
      nixos.greeter
      nixos.noctalia
      nixos.umbriel
      nixos.luciole
      nixos.fonts
    ];
    home-manager.users.${config.my.username} = {
      imports = [
        homeManager.icons
      ];
    };
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };

    services.gnome.gnome-keyring.enable = true;

    environment.systemPackages = with pkgs; [
      wl-clipboard
      seahorse
    ];
    
  };
}
