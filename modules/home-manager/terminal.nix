{ config, pkgs, ... }:
let
  warp = pkgs.warp-terminal.override { waylandSupport = true; };

  # Warp can't update itself in the nix store, and nags about that in a banner.
  # Reading this file instead of asking Warp's servers for the latest version
  # makes it believe that it is always up to date.
  channelVersions = pkgs.writeText "warp-channel-versions.json" (
    builtins.toJSON (
      pkgs.lib.genAttrs [ "dev" "preview" "stable" ] (_: {
        version = "v${warp.version}";
      })
    )
  );
in
{
  programs.warp-terminal = {
    enable = true;
    package = warp.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        wrapProgram $out/bin/warp-terminal \
          --set WARP_CHANNEL_VERSIONS_PATH ${channelVersions}
      '';
    });
    # Browser-like shortcuts. Warp already has ctrl-tab, ctrl-shift-tab,
    # ctrl-pageup/pagedown, ctrl-1 to ctrl-9, ctrl-= and ctrl-- by default.
    keybindings = {
      "workspace:new_tab" = "ctrl-t";
      "workspace:close_active_tab" = "ctrl-w";
      "app:reopen_closed_session" = "ctrl-shift-T";
      "workspace:reset_zoom" = "ctrl-0";
      # These defaults would otherwise shadow ctrl-w and ctrl-t in the prompt.
      # ctrl-backspace still deletes a word.
      "editor_view:cut_word_left" = "none";
      "workspace:trigger_external_ctrl_t_file_search" = "none";
    };
    settings = {
      agents = {
        execution_profiles = {
          default = {
            apply_code_diffs = "always_ask";
            ask_user_question = "always_ask";
            autosync_plans_to_warp_drive = true;
            command_allowlist = [
            ];
            command_denylist = [
              "bash(\\s.*)?"
              "fish(\\s.*)?"
              "pwsh(\\s.*)?"
              "sh(\\s.*)?"
              "zsh(\\s.*)?"
              "curl(\\s.*)?"
              "eval(\\s.*)?"
              "exec(\\s.*)?"
              "source(\\s.*)?"
              "wget(\\s.*)?"
              "dig(\\s.*)?"
              "nslookup(\\s.*)?"
              "host(\\s.*)?"
              "ssh(\\s.*)?"
              "scp(\\s.*)?"
              "rsync(\\s.*)?"
              "telnet(\\s.*)?"
              "rm(\\s.*)?"
            ];
            computer_use = "never";
            directory_allowlist = [
            ];
            execute_commands = "agent_decides";
            mcp_allowlist = [
            ];
            mcp_denylist = [
            ];
            mcp_permissions = "agent_decides";
            name = "Default";
            read_files = "always_allow";
            run_agents = "always_ask";
            web_search_enabled = true;
            write_to_pty = "always_ask";
          };
        };
        third_party = {
          cli_agent_toolbar_chip_selection_setting = "default";
          should_render_cli_agent_toolbar = true;
        };
        warp_agent = {
          is_any_ai_enabled = false;
          other = {
            show_agent_notifications = true;
            show_conversation_history = false;
          };
        };
      };
      appearance = {
        panes = {
          should_dim_inactive_panes = false;
        };
        spacing = "compact";
        tabs = {
          directory_tab_colors = {
            "${config.home.homeDirectory}/shears" = {
              color = "green";
            };
            "/etc/nixos" = {
              color = "red";
            };
            "${config.home.homeDirectory}/.local/share/PrismLauncher" = {
              color = "blue";
            };
            "${config.home.homeDirectory}" = {
              color = "magenta";
            };
          };
          show_indicators_button = true;
          tab_close_button_position = "right";
          workspace_decoration_visibility = "hide_fullscreen";
        };
        text = {
          ai_font_name = "IosevkaTerm Nerd Font Mono";
          font_name = "IosevkaTerm Nerd Font Mono";
          font_size = 18.0;
          ligature_rendering_enabled = true;
          match_ai_font = true;
          notebook_font_size = 14.0;
        };
        themes = {
          system_theme = true;
          theme = "adeberry";
        };
        vertical_tabs = {
          enabled = false;
        };
        window = {
          open_windows_at_custom_size = false;
          override_opacity = 100;
          zoom_level = 125;
        };
      };
      code = {
        editor = {
          auto_save = true;
          open_file_editor = "warp";
          show_code_review_button = true;
          show_global_search = true;
          show_project_explorer = true;
        };
      };
      general = {
        default_session_mode = "agent";
      };
      notifications = {
        preferences = {
          is_agent_task_completed_enabled = true;
          is_long_running_enabled = true;
          is_needs_attention_enabled = true;
          is_password_prompt_enabled = true;
          long_running_threshold = 30;
          mode = "disabled";
          play_notification_sound = true;
        };
        toast_duration_secs = 8;
      };
      privacy = {
        crash_reporting_enabled = false;
        secret_redaction = {
          enabled = true;
        };
        telemetry_enabled = false;
      };
      terminal = {
        osc52_clipboard_access = "write_only";
        input = {
          honor_ps1 = false;
          input_box_type_setting = "universal";
        };
      };
      warp_drive = {
        enabled = false;
      };
    };
  };
}
