# ./modules/terminal/editors/_nvf-configuration.nix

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
    
    autopairs.nvim-autopairs = {
      enable = true;
      setupOpts = {
        map_cr = true;
      };
    };
    
    options = {
      expandtab = true;
      tabstop = 2;
      softtabstop = 2;
      shiftwidth = 2;

      autoindent = true;
      smartindent = true;

      wrap = true;
      linebreak = true;
      breakindent = true;
      breakindentopt = "shift:2";

      clipboard = "unnamedplus";
    };
  };

}
