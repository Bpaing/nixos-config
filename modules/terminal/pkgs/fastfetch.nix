# ./modules/terminal/pkgs/fastfetch.nix
{ ... }: {
  flake.modules.homeManager.fastfetch = { lib, config,... }: {
    programs.fastfetch = {
      enable = true;
      settings = {
        display = {
          key = {
            type = "both";
          };
          separator = "  ";
        };
        modules = [
          "title"
          "separator"
          { type = "os"; key = " os"; }
          { type = "kernel"; key = " kernel"; }
          { type = "uptime"; key = " uptime"; }
          { type = "shell"; key = " shell"; }
          { type = "terminal"; key = " terminal"; }
          { type = "cpu"; key = " cpu"; }
          { type = "gpu"; key = " gpu"; }
          { type = "memory"; key = " memory"; }
          { type = "disk"; key = " disk"; }
          {
            type = "localip";
            key = " network";
            showPrefixLen = true;
            format = "{ipv4} ({ifname})";
          }
          "break"
          "colors"
        ];
      };
    };

    home.shellAliases = {
      ff = "fastfetch";
    };
  };
}
