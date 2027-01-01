# ./modules/core/desktop-environment/pkgs/noctalia.nix
{ inputs, ... }: {
  flake.modules.nixos.noctalia = { config, pkgs, ... }: {
    home-manager.users.${config.my.username} = { lib, ... }: {
      imports = [
        inputs.noctalia.homeModules.default
        ./_noctalia-templates.nix
      ];

      home.activation.ensureWallpapersDir = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        mkdir -p "home/${config.my.username}/Pictures/wallpaper"
      '';
      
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
            center = [ "workspaces" "active_window" ];
            end = [
              "media"
              "tray"
              "notifications"
              "clipboard"
              "network"
              "volume"
              "battery"
              "control-center"
              "session"
            ];
            font_weight = 200;
            margin_edge = 8;
            start = [ "clock" "weather" "bar" "wallhaven" "wallpaper" ];
            thickness = 50;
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
          weather.unit = "imperial";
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
            active_window = {
              capsule = true;
              capsule_padding = 15;
              colorize_icons = true;
              min_length = 0;
              title_scroll = "on_hover";
            };
            bar.type = "noctalia/umbriel-companion:bar";
            battery.show_label = false;
            clock.format = "{:%H:%M %a %d %b}";
            media = {
              glyph_position = "after";
              hide_when_no_media = true;
              peek = true;
              title_scroll = "on_hover";
            };
            network.show_label = false;
            tray = {
              colorize_icons = true;
              drawer = true;
            };
            volume.show_label = false;
            wallhaven.type = "noctalia/wallhaven:wallhaven";
            workspaces.show_labels = false;
          };
        };
      };
    };
  };
}
