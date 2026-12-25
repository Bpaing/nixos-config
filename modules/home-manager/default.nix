# ./homemanager/default.nix
{ config, inputs, lib, ... }:
let
  host = config.networking.hostName;
  hostHomeConfig = ../../hosts/${host}/home.nix;
in {
  options.my.username = lib.mkOption {
    type = lib.types.str;
    description = "primary username for home manager on this host";
  };
  config.home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-bak";
    extraSpecialArgs = {
      inherit inputs;
      username = config.my.username;
    };

    users.${config.my.username} = {
      imports = [
        ./home.nix
        ./terminal

        #toggleable bundles
        ./3dprint.nix
        ./bitwarden.nix
        ./notes.nix
      ] ++ lib.optional (builtins.pathExists hostHomeConfig)
          hostHomeConfig; #host-specific home manager config
    };
  };
}
