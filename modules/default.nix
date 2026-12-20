# ./modules/default.nix
{ ... }: {
  imports = [ # add to this list whenever a new module is created.
    ./base.nix
    ./hhkb.nix
  ];
}
