# ./modules/terminal/pkgs/fastfetch.nix
{ ... }: {
  flake.modules.homeManager.fastfetch = { lib, config,... }: {
    programs.fastfetch = {
      enable = true;
    };
    # home.activation.fastfetchConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    #   target="${config.xdg.configHome}/fastfetch/config.jsonc"
    #   mkdir -p "$(dirname "$target")"
    #   rm -f "$target"
    #   install -m 644 ${./fastfetch.jsonc} "$target"
    # '';

    home.shellAliases = {
      ff = "fastfetch";
    };
  };
}
