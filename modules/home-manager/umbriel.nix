{ inputs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default ];

  # Hides the system-wide autostart entry. GNOME starts IBus without it.
  xdg.configFile."autostart/ibus-daemon.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=IBus
    Hidden=true
  '';

  programs.umbriel = {
    enable = true;
    settings = {
      general = {
        autostart = [ "noctalia" ];
        show_cheatsheet = false;
        focus_on_activate = true;
      };

      # NixOS points apps to IBus because GNOME is installed, but it doesn't run here.
      environment = {
        QT_IM_MODULE = "";
        XMODIFIERS = "";
      };

      output.eDP-1 = {
        scale = 1.15;
      };

      input = {
        keyboard = {
          layout = "de";
          repeat_delay = 192;
          repeat_rate = 32; # Repeats per second, not delay
        };
        touchpad = {
          tap = true;
          # natural_scroll = true;
        };
      };

      appearance = {
        prefer_no_csd = true;
        blur = {
          radius = 3;
        };
      };

      layer_rule = [
        {
          blur_popups = true;
          match = {
            namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
          };
        }
        {
          blur_optimized = false;
          match = {
            namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
          };
        }
      ];

      layout = {
        extent_presets = [
          0.333
          0.5
          0.667
        ];
        scrolling.default_extent_fraction = 1.0;
        gap = 0;
        struts = {
          left = 0;
          right = 0;
          top = 0;
          bottom = 0;
        };
      };

      window_rule = [
        {
          corner_radius = 8;
          border_width = 0;
          blur = true;
        }
        {
          match.is_focused = false;
          opacity = 0.875;
        }
        {
          match.is_focused = true;
          opacity = 1.0;
        }
        # This is a strange way of doing:
        # - Open a zed project maximized
        # - Open small zed editors (e.g. jj describe) as floatings
        {
          match.app_id = "^dev\\.zed\\.Zed$";
          default_floating = true;
          default_floating_size = {
            width = 0.5;
            height = 0.5;
          };
          blur = false;
          opacity = 0.875;
          default_position = {
            x = 0;
            y = 0;
            anchor = "top_right";
          };
        }
        {
          match.app_id = "^dev\\.zed\\.Zed$";
          match.title = "^(.+) — (?!\\1$)";
          default_floating = false;
          opacity = 1;
          default_maximize_to_edges = true;
        }
        {
          default_floating = true;
          default_floating_size_px = {
            height = 600;
            width = 800;
          };
          match = {
            app_id = "^dev\\.noctalia\\.UmbrielSharePicker$";
          };
        }
        {
          default_floating = true;
          default_floating_size_px = {
            height = 640;
            width = 940;
          };
          match = {
            app_id = "^dev\\.noctalia\\.UmbrielShortcuts$";
          };
        }
        {
          default_floating = true;
          default_maximize = false;
          default_position = {
            anchor = "bottom_right";
            x = 20;
            y = 20;
          };
          match = {
            title = "^(Picture-in-Picture|Picture in picture)$";
          };
        }
        {
          default_focused = false;
          default_pinned = true;
          default_position = {
            anchor = "bottom_right";
            x = 0;
            y = 0;
          };
          match = {
            title = "^notificationtoasts_.+_desktop";
          };
        }
      ];

      keybinds = {
        "Mod+down" = "window-focus-or-workspace-down";
        "Mod+left" = "window-focus-left";
        "Mod+right" = "window-focus-right";
        "Mod+up" = "window-focus-or-workspace-up";
        "Mod+Shift+down" = "window-move-or-workspace-down";
        "Mod+Shift+left" = "column-move-left";
        "Mod+Shift+right" = "column-move-right";
        "Mod+Shift+up" = "window-move-or-workspace-up";
        "Mod+Home" = "column-focus-first";
        "Mod+End" = "column-focus-last";
        "Mod+Shift+Home" = "column-move-to-first";
        "Mod+Shift+End" = "column-move-to-last";

        "Mod+L" = {
          action = "spawn noctalia msg session lock";
          repeat = false;
        };
        "Mod+S" = {
          action = "spawn noctalia msg panel-toggle control-center";
          repeat = false;
        };
        "Mod+Ctrl+S" = {
          action = "spawn noctalia msg settings-toggle";
          repeat = false;
        };
        "Mod+V" = {
          action = "spawn noctalia msg panel-toggle clipboard";
          repeat = false;
        };
        "Ctrl+Alt+Delete" = {
          action = "session-quit";
          repeat = false;
        };

        Print = {
          action = "spawn noctalia msg screenshot-region";
          repeat = false;
        };
        "Shift+Print" = {
          action = "spawn noctalia msg screenshot-region --annotate";
          repeat = false;
        };

        "Mod+Ctrl+Plus" = "window-modify-secondary-extent +0.02";
        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
        "Mod+Plus" = "window-modify-primary-extent +0.02";
        "Mod+Minus" = "window-modify-primary-extent -0.02";

        "Mod+M" = {
          action = "window-toggle-maximize";
          repeat = false;
        };
        "Mod+shift+M" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };
        "Mod+ctrl+M" = {
          action = "window-toggle-windowed-fullscreen";
          repeat = false;
        };

        Mod = "spawn noctalia msg panel-toggle launcher";
        "Mod+shift+question" = "cheatsheet-toggle"; # shift is always on when you hit `?`
        "Mod+Ctrl+WheelDown" = "zoom-out";
        "Mod+Ctrl+WheelUp" = "zoom-in";
        "Mod+Escape" = "session-quit";
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";

        "Mod+Shift+C" = {
          action = "window-move-to-scratchpad";
          repeat = false;
        };
        "Mod+Control+C" = {
          action = "window-restore-from-scratchpad";
          repeat = false;
        };
        "Mod+C" = "scratchpad-toggle";

        "Mod+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };

        XF86AudioLowerVolume = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };
        XF86AudioMute = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        XF86AudioNext = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };
        XF86AudioPlay = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        XF86AudioStop = {
          action = "spawn noctalia msg media stop";
          allow_when_locked = true;
          repeat = false;
        };
        XF86AudioMicMute = {
          action = "spawn noctalia msg mic-mute";
          allow_when_locked = true;
          repeat = false;
        };
        XF86AudioPrev = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };
        XF86AudioRaiseVolume = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };
        XF86MonBrightnessDown = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };
        XF86MonBrightnessUp = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };
      };

    };
  };
}
