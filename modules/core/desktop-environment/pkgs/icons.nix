# ./modules/core/desktop-environment/pkgs/icons.nix
{ ... }: {
  flake.modules.homeManager.icons = { pkgs, ... }: {
    home.packages = with pkgs; [
      papirus-icon-theme
      glib
    ];
    gtk = {
      enable = true;
      iconTheme = {
        name = "Papirus";
        package = pkgs.papirus-icon-theme;
      };
    };
  };
}
