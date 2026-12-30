# ./modules/core/desktop-environment/pkgs/noctalia.nix
{ inputs, ... }: {
  flake.modules.nixos.noctalia = { config, pkgs, ... }: {
    home-manager.users.${config.my.username} = {
      imports = [
        inputs.noctalia.homeModules.default
        ./_noctalia-templates.nix
      ];

      programs.noctalia = {
        enable = true;
        systemd.enable = true;

        extraPackages = with pkgs; [
          (python3.withPackages (ps: with ps; [ tomlkit ]))
          imagemagick
        ];
        settings = {
          accessibility = {
            font_scale = 1.15;
          };
          bar.default = {
            background_opacity = 0.9;
            center = [ "workspaces" ];
            end = [
              "clock"
              "media"
              "tray"
              "notifications"
              "clipboard"
              "network"
              "bluetooth"
              "volume"
              "battery"
              "control-center"
              "session"
            ];
            font_weight = 200;
            margin_edge = 8;
            scale = 1.15;
            start = [ "bar" "wallhaven" "wallpaper" "widget" ];
            thickness = 50;
            widget_spacing = 10;
          };
          control_center = {
            sidebar_section = "none";
          };
          idle = {
            behavior = {
              lock = {
                action = "lock";
                enabled = true;
                timeout = 900.0;
              };
              lock-and-suspend = {
                action = "lock_and_suspend";
                enabled = true;
                timeout = 3600.0;
              };
              screen-off = {
                action = "screen_off";
                enabled = true;
                timeout = 60.0;
              };
            };
            behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
          };
          location.auto_locate = true;
          nightlight = {
            enabled = true;
            temperature_day = 6500;
            temperature_night = 3000;
          };
          plugins = {
            enabled = [
              "noctalia/umbriel-companion"
              "0rz0rz0rz/umbriel-settings"
              "noctalia/wallhaven"
              "vn1k/icons"
              "dmopp/settings-to-nix"
            ];
            source = [
              {
                name = "official";
                kind = "path";
                location = "${inputs.noctalia-official-plugins}";
                enabled = true;
              }
              {
                name = "community";
                kind = "path";
                location = "${inputs.noctalia-community-plugins}";
                enabled = true;
              }
            ];
          };
          shell = {
            animation.speed = 2.0;
            greeter_sync.auto_sync = true;
            launcher = {
              default_view = "pinned";
              category_icons_only = true;
            };
            panel = {
              open_near_click_control_center = true;
              open_near_click_session = true;
            };
          };
          theme = {
            mode = "dark";
            source = "wallpaper";
            wallpaper_scheme = "soft";
          };
          wallpaper = {
            directory = "/home/${config.my.username}/Pictures/wallpaper";
            transition = [ "diamond" "disc" "honeycomb" "pixel" ];
          };
          widget = {
            battery.show_label = false;
            media = {
              artist_first = true;
              hide_when_no_media = true;
            };
            network.show_label = false;
            volume.show_label = false;
            workspaces.show_labels = false;
          };
        };
      };
    };
  };
}
