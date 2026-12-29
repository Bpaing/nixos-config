# ./modules/core/desktop-environment/pkgs/luciole.nix
{ inputs, ... }: {
  flake.modules.nixos.luciole = { config, ... }: {
    imports = [ inputs.luciole.nixosModules.default ];
    services.gvfs.enable = true;

    home-manager.users.${config.my.username} = {
      imports = [ inputs.luciole.homeModules.default ];
      programs.luciole.enable = true;
    };
  };
}
