# ./modules/apps/3dprint.nix
{ ... }: {
  flake.modules.homeManager._3dprint = { pkgs, ... }: {
    home.packages = with pkgs; [
      orca-slicer
    ];
  };
}
