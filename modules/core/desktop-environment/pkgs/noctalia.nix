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
          idle.behavior = {
            location.auto_locate = true;
            lock = {
              enabled = true;
              time = 900;
              action = "lock";
            };
            nightlight = {
              enabled = true;
              temperature_day = 6500;
              temperature_night = 3000;
            };
            screen-off = {
              enabled = true;
              time = 180;
              action = "screen_off";
            };
            suspend = {
              enabled = true;
              time = 3600;
              action = "lock_and_suspend";
            };
          };
          plugins = {
            enabled = [
              "noctalia/umbriel-companion"
              "0rz0rz0rz/umbriel-settings"
              "noctalia/wallhaven"
              "vn1k/icons"
              "dmopp/settings-to-nix"
            ];
            sources = [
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
          plugin_settings = {
            "noctalia/wallhaven" = {
              browser_open_near_click = true;
              download_dir = "/home/${config.my.username}/Pictures/wallpaper";
            };
          };
          shell = {
            animation.speed = 2.0;
            control_center = {
              sidebar_section = "none";
            };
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
            bar.type = "noctalia/umbriel-companion:bar";
            battery.show_label = false;
            media = {
              artist_first = true;
              hide_when_no_media = true;
            };
            network.show_label = false;
            volume.show_label = false;
            wallhaven.type = "noctalia/wallhaven:wallhaven";
            widget.type = "vn1k/icons:widget";
            workspaces.show_labels = false;
          };
        };
      };
    };
  };
}
