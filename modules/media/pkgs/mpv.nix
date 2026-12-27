# ./modules/media/pkgs/mpv.nix
{ ... }: {
  flake.modules.homeManager.mpv = { pkgs, ... }: {
    programs.mpv = {
      enable = true;

      config = {
        profile = "high-quality";
        hwdec = "auto";
      };
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "video/mp4" = "mpv.desktop";
        "video/x-matroska" = "mpv.desktop"; # .mkv
        "video/webm" = "mpv.desktop";
        "video/avi" = "mpv.desktop";
        "video/x-msvideo" = "mpv.desktop";
        "video/quicktime" = "mpv.desktop"; # .mov
        "video/mpeg" = "mpv.desktop";
        "video/ogg" = "mpv.desktop";

        "audio/mpeg" = "mpv.desktop";
        "audio/flac" = "mpv.desktop";
        "audio/ogg" = "mpv.desktop";
        "audio/opus" = "mpv.desktop";
        "audio/mp4" = "mpv.desktop";
        "audio/x-wav" = "mpv.desktop";
      };
    };
  };
}
