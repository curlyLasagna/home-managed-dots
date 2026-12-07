{ inputs, ... }:
{
  flake.homeModules."mangowm" =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.wayland.windowManager.mango;
      palette = config.myHost.colorscheme.palette;
      barDecorate = {
        corner_radius = 0;
        border_width = 1;
        border_color = "0x${palette.border}ff";
        bg_color = "0x${palette.bg}ff";
        fg_color = "0x${palette.fg}ff";
        focus_bg_color = "0x${palette.selection}ff";
        focus_fg_color = "0x${palette.accent}ff";
        font_desc = "ZedMono Nerd Font 12";
        padding_x = 8;
        padding_y = 2;
      };
      waylockLock = "waylock -init-color 0x${palette.bg} -input-color 0x${palette.selection} -input-alt-color 0x${palette.overlay} -fail-color 0x${palette.red}";
      mangoLib = import "${inputs.mango}/nix/lib.nix" lib;
      configText =
        lib.optionalString (cfg.settings != { }) (
          mangoLib.toMango {
            topCommandsPrefixes = cfg.topPrefixes;
            bottomCommandsPrefixes = cfg.bottomPrefixes;
          } cfg.settings
        )
        + lib.optionalString (cfg.extraConfig != "") cfg.extraConfig
        + lib.optionalString (cfg.autostart_sh != "") "\nexec_once=~/.config/mango/autostart.sh\n";
    in
    {
      imports = [ inputs.mango.hmModules.mango ];

      wayland.windowManager.mango = {
        enable = true;
        bottomPrefixes = [ "exec_once" ];

        settings = {
          # Shadows
          shadows = 0;
          layer_shadows = 0;
          shadow_only_floating = 1;
          shadows_size = 10;
          shadows_blur = 15;
          shadows_position_x = 0;
          shadows_position_y = 0;
          shadows_color = "0x${palette.shadow}ff";

          # Opacity
          focused_opacity = "1.0";
          unfocused_opacity = "1.0";

          # Animations
          animations = 0;
          layer_animations = 0;
          animation_type_open = "slide";
          animation_type_close = "slide";
          animation_fade_in = 0;
          animation_fade_out = 0;
          tag_animation_direction = 1;
          zoom_initial_ratio = "0.4";
          zoom_end_ratio = "0.8";

          # Layouts
          circle_layout = "tile,monocle";

          # Master-Stack Layout
          new_is_master = 1;
          default_master_factor = "0.55";
          default_master_count = 1;
          tag_num = 9;
          smart_gaps = 0;

          # Monocle Layout
          monocle = {
            tab_mode = 1;
            no_border = 1;
            no_gap = 1;
            no_radius = 1;
          };

          # Tab, Group & Title Message Bars
          tab_bar = {
            height = 28;
            decorate = barDecorate;
          };
          group_bar = {
            height = 28;
            button_color = "0x${palette.accent}ff";
            decorate = barDecorate;
          };
          title_message_bar = {
            height = 52;
            gap = 20;
            decorate = barDecorate;
          };

          # Overview
          hotarea_size = 10;
          enable_hotarea = 0;
          hotarea_disable_on_fullscreen = 1;
          overview_gap_inner = 5;
          overview_gap_outer = 30;
          overcircle_center_ratio = "0.5";
          workspace_overview = {
            border_width = 2;
            gap = 5;
            drag_threshold = 5;
            occupied_keep_seen_tags = 1;
            scroll_direction = "vertical";
            scroll_ratio = "0.8";
            drag_scroll_speed = "1.5";
            scroll_decel_start_interval = 50;
            scroll_decel_gain = "0.5";
            focused_dim_opacity = "0.0";
            unfocused_dim_opacity = "0.2";
          };

          # Misc
          no_border_when_single = 1;
          focus_on_activate = 1;
          axis_bind_apply_timeout = 100;
          idle_inhibit_ignore_visible = 0;
          idle_inhibit_when_fullscreen = 0;
          sloppy_focus = 1;
          warp_cursor = 1;
          focus_cross_monitor = 0;
          focus_direction_only_zone_overlap = 1;
          focus_cross_tag = 0;
          enable_floating_snap = 0;
          snap_distance = 30;
          float_full_to_top = 0;
          cursor_size = 24;
          drag_tile_to_tile = 1;
          drag_tile_small = 1;

          # Keyboard
          repeat_rate = 25;
          repeat_delay = 600;
          numlock_on = 0;
          xkb_rules_layout = "us";

          # Trackpad
          disable_trackpad = 0;
          tap_to_click = 1;
          tap_and_drag = 1;
          drag_lock = 1;
          trackpad = {
            natural_scrolling = 1;
            disable_while_typing = 1;
            left_handed = 0;
            middle_button_emulation = 0;
          };
          swipe_min_threshold = 1;

          # Mouse
          mouse_natural_scrolling = 0;

          # Appearance
          gap_inner_horizontal = 1;
          gap_inner_vertical = 1;
          gap_outer_horizontal = 1;
          gap_outer_vertical = 1;
          scratchpad_width_ratio = "0.8";
          scratchpad_height_ratio = "0.9";
          border_px = 4;
          root_color = "0x${palette.bg}ff";
          border_color = "0x${palette.border}ff";
          drop_color = "0x${palette.green}55";
          split_color = "0x${palette.yellow}ff";
          focus_color = "0x${palette.accent}ff";
          maximized_screen_color = "0x${palette.green}ff";
          urgent_color = "0x${palette.red}ff";
          scratchpad_color = "0x${palette.cyan}ff";
          global_color = "0x${palette.magenta}ff";
          overlay_color = "0x${palette.overlay}ff";

          # Tile layout by default
          tag_rule = builtins.genList (i: "id:${toString (i + 1)},layout_name:tile") 9;

          # Key Bindings
          bind = [
            # Reload config
            "SUPER,r,reload_config"

            # Menu and terminal
            "SUPER,d,spawn,fuzzel"
            "SUPER,v,spawn_shell,cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"
            "SUPER,Return,spawn,alacritty"

            # Exit
            "SUPER+SHIFT,q,quit"
            "SUPER,q,killclient,"

            # Workspace overview
            "SUPER,Tab,toggleworkspaceoverview,all"
            "ALT,Tab,overcircle,next"

            # Switch window focus
            "SUPER,h,focusdir,left"
            "SUPER,l,focusdir,right"
            "SUPER,k,focusdir,up"
            "SUPER,j,focusdir,down"

            # Move window
            "SUPER+SHIFT,k,move_client,up"
            "SUPER+SHIFT,j,move_client,down"
            "SUPER+SHIFT,h,move_client,left"
            "SUPER+SHIFT,l,move_client,right"

            # Switch window status
            "SUPER,g,toggleglobal,"
            "SUPER,backslash,togglefloating,"
            "SUPER,a,togglemaximizescreen,"
            "SUPER,i,minimized,"
            "SUPER,o,toggleoverlay,"
            "SUPER+SHIFT,I,restore_minimized"
            "ALT,z,toggle_scratchpad"

            # Switch layout
            "SUPER,n,switch_layout"
          ]
          # Tag switch
          ++ builtins.genList (i: "SUPER,${toString (i + 1)},view,${toString (i + 1)},0") 9
          # Move client to tag
          ++ builtins.genList (i: "SUPER+SHIFT,${toString (i + 1)},tag,${toString (i + 1)},0") 9
          ++ [
            # Monitor switch
            "alt+shift,Left,focusmon,left"
            "alt+shift,Right,focusmon,right"
            "SUPER+Alt,Left,tagmon,left"
            "SUPER+Alt,Right,tagmon,right"

            # Move floating window
            "CTRL+SHIFT,Up,movewin,+0,-50"
            "CTRL+SHIFT,Down,movewin,+0,+50"
            "CTRL+SHIFT,Left,movewin,-50,+0"
            "CTRL+SHIFT,Right,movewin,+50,+0"

            # Resize floating window
            "CTRL+ALT,Up,resizewin,+0,-50"
            "CTRL+ALT,Down,resizewin,+0,+50"
            "CTRL+ALT,Left,resizewin,-50,+0"
            "CTRL+ALT,Right,resizewin,+50,+0"

            # System
            "NONE,XF86MonBrightnessUp,spawn,brightnessctl set +10%"
            "NONE,XF86MonBrightnessDown,spawn,brightnessctl set 10%-"
            "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"
            "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
            "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
          ];

          # Mouse Button Bindings
          mousebind = [
            "SUPER,btn_left,moveresize,curmove"
            "SUPER,btn_right,moveresize,curresize"
          ];

          # Axis Bindings
          axisbind = [
            "SUPER,UP,viewtoleft_have_client"
            "SUPER,DOWN,viewtoright_have_client"
          ];

          # Gesture Bindings
          gesturebind = [
            "none,left,3,focusdir,left"
            "none,right,3,focusdir,right"
            "none,up,3,focusdir,up"
            "none,down,3,focusdir,down"
            "none,right,4,viewprev_have_client"
            "none,left,4,viewnext_have_client"
            "none,up,4,enteroverview"
            "none,down,4,leaveoverview"
          ];

          # Layer Rules
          layer_rule = [
            "animation_type_open:zoom,layer_name:rofi"
            "animation_type_close:zoom,layer_name:rofi"
          ];

          # Autostart
          exec_once = [
            "waybar"
            "wl-paste --type text --watch cliphist store"
            "wl-paste --type image --watch cliphist store"
          ];
        };
      };

      # Upstream wayland.windowManager.mango runs `${cfg.package}/bin/mango -c "$out" -p`
      # when generating config.conf. When package is pkgs.emptyDirectory (pacman-managed),
      # bypass that build-time binary check while still using mangowm's own toMango renderer.
      xdg.configFile."mango/config.conf".source = lib.mkIf (cfg.package == pkgs.emptyDirectory) (
        lib.mkForce (pkgs.writeText "mango-config.conf" configText)
      );
    };
}
