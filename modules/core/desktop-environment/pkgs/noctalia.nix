# ./modules/core/desktop-environment/pkgs/noctalia.nix
{ inputs, ... }: {
  flake.modules.nixos.noctalia = { config, pkgs, ... }: {
    home-manager.users.${config.my.username} = {
      imports = [
        inputs.noctalia.homeModules.default
        ./_noctalia-templates.nix
      ];

      programs.noctalia = {
        enable = true;
        systemd.enable = true;

        extraPackages = with pkgs; [
          python3
          python3Packages.tomlkit
        ];
        settings = {
          plugins = {
            enabled = [
              "noctalia/umbriel-companion"
              "0rz0rz0rz/umbriel-settings"
            ];

            source = [
              {
                name = "official";
                kind = "path";
                location = "${inputs.noctalia-official-plugins}";
                enabled = true;
              }
              {
                name = "community";
                kind = "path";
                location = "${inputs.noctalia-community-plugins}";
                enabled = true;
              }
            ];
          };
        };
      };
    };
  };
}
