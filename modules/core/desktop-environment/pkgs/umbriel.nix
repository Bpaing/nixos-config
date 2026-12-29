# ./modules/core/desktop-environment/pkgs/umbriel.nix
{ inputs, ... }:
let
  umbrielConfig = builtins.fromTOML (builtins.readFile ./umbriel.toml);
in {
  flake.modules.nixos.umbriel = { config, ... } : {
    imports = [
      inputs.umbriel.nixosModules.default
    ];
    programs.umbriel.enable = true;

    home-manager.users.${config.my.username} = {
      imports = [
        inputs.umbriel.homeModules.default
      ];

      programs.umbriel = {
        enable = true;
        settings = umbrielConfig;
      };
    };
  };
}

