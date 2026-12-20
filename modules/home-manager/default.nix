# ./homemanager/default.nix
{ inputs, ... }: {
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-bak";
    extraSpecialArgs = { inherit inputs; };

    users.<username> = import ./home.nix;
  };
}
