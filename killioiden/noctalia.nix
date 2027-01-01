{ inputs, ... }:
{
  home-manager.users.killioiden = {
    imports = [ inputs.noctalia.homeModules.default ];

    programs.noctalia = {
      enable = true;
      settings = {
        bar = {
          order = [ "widgets" ];
          widgets = {
            capsule = true;
            center = [ "workspaces" ];
            end = [
              "tray"
              "color-picker"
              "media"
              "clipboard"
              "bluetooth"
              "brightness"
              "battery"
              "control-center"
              "session"
            ];
            start = [
              "clock"
              "launcher"
              "wallpaper"
              "cpu"
              "temp"
              "ram"
            ];
          };
        };
        location = {
          address = "Den Haag, Nederland";
        };
        lockscreen_widgets = {
          enabled = true;
          grid = {
            cell_size = 24;
            major_interval = 4;
            visible = true;
          };
          schema_version = 2;
          widget = {
            "lockscreen-login-box@DP-2" = {
              box_height = 196;
              box_width = 896;
              cx = 1280;
              cy = 1268;
              output = "DP-2";
              placement_height = 1440;
              placement_width = 2560;
              rotation = 0;
              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12;
                center_password_text = false;
                input_opacity = 1;
                input_radius = 6;
                layout = "regular";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = true;
                show_session_buttons = true;
                show_unlock_hint = true;
                show_weather = true;
              };
              type = "login_box";
            };
            "lockscreen-login-box@eDP-1" = {
              box_height = 196;
              box_width = 810;
              cx = 720;
              cy = 778;
              output = "eDP-1";
              placement_height = 960;
              placement_width = 1440;
              rotation = 0;
              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12;
                center_password_text = false;
                input_opacity = 1;
                input_radius = 6;
                layout = "regular";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = true;
                show_session_buttons = true;
                show_unlock_hint = true;
                show_weather = true;
              };
              type = "login_box";
            };
            lockscreen-widget-0000000000000001 = {
              box_height = 192;
              box_width = 384;
              cx = 224;
              cy = 144;
              output = "DP-2";
              placement_height = 1440;
              placement_width = 2560;
              rotation = 0;
              settings = {
                background = false;
                clock_style = "digital";
              };
              type = "clock";
            };
            lockscreen-widget-0000000000000003 = {
              box_height = 192;
              box_width = 384;
              cx = 224;
              cy = 1200;
              output = "DP-2";
              placement_height = 1440;
              placement_width = 2560;
              rotation = 0;
              type = "media_player";
            };
            lockscreen-widget-0000000000000004 = {
              box_height = 0;
              box_width = 0;
              cx = 1280;
              cy = 1071;
              output = "DP-2";
              placement_height = 1440;
              placement_width = 2560;
              rotation = 0;
              type = "welcome";
            };
          };
          widget_order = [
            "lockscreen-login-box@eDP-1"
            "lockscreen-login-box@DP-2"
            "lockscreen-widget-0000000000000001"
            "lockscreen-widget-0000000000000003"
            "lockscreen-widget-0000000000000004"
          ];
        };
        shell = {
          avatar_path = "/home/killioiden/Pictures/wallpapers/Banger.jpg";
        };
        theme = {
          source = "wallpaper";
        };
        wallpaper = {
          default = {
            path = "/home/killioiden/Pictures/wallpapers/empty.jpg";
          };
          last = {
            path = "/home/killioiden/Pictures/wallpapers/empty.jpg";
          };
        };
      };
    };
  };
}
