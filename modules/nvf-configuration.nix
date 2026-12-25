# ./modules/nvf-configuration.nix

# This is a standalone configuration that can be used
# outside of NixOS and Home Manager modules.
{ pkgs, lib, ... }: {
  vim = {
    theme = {
      enable = true;
      name = "gruvbox";
      style = "dark";
    };

    statusline.lualine.enable = true;
    telescope.enable = true;
    autocomplete.nvim-cmp.enable = true;
    lsp.enable = true;

    languages = {
      enableTreesitter = true;

      nix.enable = true;
    };
  };

}
