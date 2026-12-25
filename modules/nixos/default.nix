# ./modules/default.nix
{ ... }: {
  imports = [ # add to this list whenever a new nixos module is created.
    ./system.nix

    #toggleable bundles
    ./hhkb.nix
    ./gaming.nix
    ./backup.nix
    ./entertainment.nix
  ];
}
