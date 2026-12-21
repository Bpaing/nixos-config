# ./modules/default.nix
{ ... }: {
  imports = [ # add to this list whenever a new nixos module is created.
    ./system.nix
    ./hhkb.nix
    ./gaming.nix
    ./entertainment.nix
    ./bitwarden.nix
    ./3dprint.nix
    ./notes.nix
    ./backup.nix
  ];
}
