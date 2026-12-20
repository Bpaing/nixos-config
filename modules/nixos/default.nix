# ./modules/default.nix
{ ... }: {
  imports = [ # add to this list whenever a new module is created.
    ./base.nix
    ./hhkb.nix
    ./gaming.nix
    ./bitwarden.nix
    ./entertainment.nix
    ./3dprint.nix
  ];
}
