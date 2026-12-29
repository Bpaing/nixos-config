# ./modules/core/desktop-environment/pkgs/greeter.nix
{ inputs, ... }: {
  flake.modules.nixos.greeter = { config, ... }: {
    imports = [ inputs.noctalia-greeter.nixosModules.default ];
    
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        cursor.size = 24;
        keyboard.layout = "us";
      };
      passwordless-sync-users = [ "${config.my.username}"];
    };
    security.pam.services = {
      greetd.enableGnomeKeyring = true;
      login.enableGnomeKeyring = true;
    };
  };
}
