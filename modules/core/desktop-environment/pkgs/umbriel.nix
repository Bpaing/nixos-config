# ./modules/core/desktop-environment/pkgs/umbriel.nix
{ inputs, ... }:
let
  base = builtins.fromTOML (builtins.readFile ./umbriel.toml);
in {
  flake.modules.nixos.umbriel = { config, lib, ... } : {
    imports = [
      inputs.umbriel.nixosModules.default
    ];
    programs.umbriel.enable = true;

    home-manager.users.${config.my.username} = { config, ...}: {
      imports = [
        inputs.umbriel.homeModules.default
      ];

      programs.umbriel = {
        enable = true;
        settings = lib.recursiveUpdate base {
          include.optional.files = [
            "${config.home.homeDirectory}/.config/umbriel/noctalia.toml"
          ];
          keybinds = {
            "Mod+Slash" = { action = "cheatsheet-toggle"; repeat = false; };
            "Mod+Shift+H" = { action = "column-move-left"; repeat = false; };
            "Mod+Shift+J" = { action = "window-move-down"; repeat = false; };
            "Mod+Shift+K" = { action = "window-move-up"; repeat = false; };
            "Mod+Shift+L" = { action = "column-move-right"; repeat = false; };
          };
        };
      };
    };
  };
}

