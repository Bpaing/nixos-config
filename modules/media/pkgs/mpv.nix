# ./modules/media/pkgs/mpv.nix
{ ... }: {
  flake.modules.homeManager.mpv = { pkgs, ... }: {
    programs.mpv = {
      enable = true;
      package = pkgs.mpv.override {
        youtubeSupport = false;
      };

      config = {
        profile = "high-quality";
        vo = "gpu-next";
        hwdec = "auto";
        gpu-context = "wayland";
        keep-open = "yes";
      };
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "video/*" = "mpv.desktop";
        "audio/*" = "mpv.desktop";
      };
    };
    xdg.configFile."mimeapps.list".force = true;
  };
}
