# ./modules/apps/browser.nix
{ ... }: {
  flake.modules.nixos.browser = { config, ... }: {
    programs.chromium = {
      enable = true;
      extraOpts = {
        "DefaultSearchProviderEnabled" = true;
        "DefaultSearchProviderName" = "Google";
        "DefaultSearchProviderKeyword" = "google.com";
        "DefaultSearchProviderSearchURL" = "https://www.google.com/search?q={searchTerms}";
      };
    };

    home-manager.users.${config.my.username} = {
      programs.firefox = {
        enable = true;
        policies = {
          DisplayBookmarksToolbar = "always";
        };
      };
    };
  };
}
