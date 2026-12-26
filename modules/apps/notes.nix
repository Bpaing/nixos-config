# ./modules/apps/notes.nix
{ ... }: {
  flake.modules.homeManager.notes = { pkgs, ... }: {
    home.packages = with pkgs; [
      simplenote
    ];
  };
}
