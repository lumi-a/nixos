{ pkgs, config, ... }:
{
  home.packages = with pkgs; [
    tldr
    ripgrep
    fd
    dust
    kalker
    sd
    nil
    nixfmt
    uv
    pandoc
    glow
    micro
    git-absorb
    yazi
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableFishIntegration = true;
      config.global.hide_env_diff = true;
    };

    jujutsu = {
      enable = true;
      settings = {
        user = { inherit (config.programs.git.settings.user) name email; };
        signing = {
          backend = "ssh";
          key = config.programs.git.signing.key;
          behavior = "drop";
        };
        revsets.git-sign-on-push = "~signed() & mine()";
        ui = {
          diff-formatter = [
            "${pkgs.difftastic}/bin/difft"
            "--color=always"
            "$left"
            "$right"
          ];

          default-command = [
            "log"
            "-T"
            "oneline"
            "--reversed"
            "-n"
            "16"
            "--no-pager"
          ];
        };
        templates.log = "builtin_log_compact_full_description";

        template-aliases = {
          "format_short_signature(signature)" = "coalesce(signature.name(), name_placeholder)";
          "format_short_signature_oneline(signature)" = "format_short_signature(signature)";
          "format_short_change_id(id)" = "id.shortest()";

          oneline = "oneline(self)";
          "oneline(commit)" = ''
            if(commit.root(),
              format_root_commit(commit),
              label(
                separate(" ",
                  if(commit.current_working_copy(), "working_copy"),
                  if(commit.immutable(), "immutable", "mutable"),
                  if(commit.conflict(), "conflicted"),
                ),
                separate(" ",
                  pad_end(3, format_short_change_id_with_change_offset(commit)),
                  if(!commit.mine(), format_short_signature_oneline(commit.author())),
                  commit.bookmarks(),
                  commit.tags(),
                  commit.working_copies(),
                  format_commit_labels(commit),
                  if(commit.empty(), empty_commit_marker),
                  if(commit.description(),
                    commit.description().first_line(),
                    label(if(commit.empty(), "empty"), description_placeholder),
                  ),
                ) ++ "\n",
              )
            )
          '';
        };
      };
    };

    mergiraf = {
      enable = true;
      enableJujutsuIntegration = true;
      enableGitIntegration = true;
    };

    fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting # Disable greeting
        tput cup $LINES 0 # Move prompt to bottom
      '';
      plugins = [ ];
      shellAbbrs = {
        rebuild = "sudo nixos-rebuild switch";
        nxr = {
          setCursor = true;
          expansion = "nix run nixpkgs#%";
        };
        nxs = {
          setCursor = true;
          expansion = "nix shell nixpkgs#%";
        };
        gitc = {
          expansion = "git commit -am \"%\"";
          setCursor = true;
        };
        gita = "git commit -a --amend";
        gitd = {
          expansion = "git diff";
          setCursor = true;
        };
        gits = "git status --short";
        j = "jj";
        jn = "jj next -e";
        jp = "jj prev -e";
        je = "jj edit";
        jc = {
          expansion = "jj commit -m \"%\"";
          setCursor = true;
        };
        jd = "jj describe";
        ruff = "uv run ruff";
        rufle = {
          expansion = "uv run ruff rule \"%\" | glow";
          setCursor = true;
        };
        pytest = "uv run pytest";
        ty = "uv run ty";
        rip = "gio trash";
        zed = "zeditor";
        config = "cd /etc/nixos; zeditor /etc/nixos";
        jpush = "jj bookmark move main --to @- && jj git push -b main";
      };
      shellAliases.l = "lll";
      functions = {
        lll = {
          body = ''
            if test (count $argv) -eq 0 # No arguments supplied
              ls
            else if test -d $argv[1] # Directory
              ls $argv
            else if string match -q "*.md" $argv[1] # Markdown
              glow $argv
            else
              bat $argv
            end;
          '';
          wraps = "ls";
        };

        y = {
          body = ''
            set tmp (mktemp -t "yazi-cwd.XXXXXX")
            command yazi $argv --cwd-file="$tmp"
            if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
              builtin cd -- "$cwd"
            end
            rm -f -- "$tmp"
          '';
          wraps = "yazi";
        };

        clip = {
          body = ''
            if isatty stdin
                fish_clipboard_paste
            else
                fish_clipboard_copy
            end
          '';
        };

        check-all-repos.body = ''
          set -l dirs $argv
          test (count $dirs) -eq 0; and set dirs ~ /etc/nixos

          fd '^\.git$' --hidden --type d --prune $dirs \
              --exclude .cache --exclude .config --exclude .local \
              --exclude .mozilla --exclude .var --exclude .steam\
          | sort | while read -l gitpath
              set -l repo (path dirname -- $gitpath)
              set -l dirty (command git -C $repo -c color.status=false status --porcelain 2>/dev/null)
              set -l stashed (command git -C $repo stash list 2>/dev/null | count)

              set -l c_color green
              set -l c_text "✓ No changes "
              if test -n "$dirty"
                  set c_color red
                  set c_text "✗ Uncommitted"
              end

              set -l s_color green
              set -l s_text "✓ No Stash"
              if test $stashed -gt 0
                  set s_color red
                  set s_text "✗ Stashed  "
              end

              if test "$c_color" = green; and test "$s_color" = green
                  set_color brblack
                  echo "$c_text  $s_text  $repo"
                  set_color normal
              else
                  set_color $c_color
                  printf "%s  " $c_text
                  set_color $s_color
                  printf "%s  " $s_text
                  set_color normal
                  echo $repo
              end
          end
        '';
      };
    };

    starship = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        # Quite unfortunate.
        format = "$username$hostname$localip$shlvl$singularity$kubernetes$nats$directory$vcsh$vcs\${custom.jj_desc}$docker_context$package$bun$c$cmake$cobol$cpp$daml$dart$deno$dotnet$elixir$elm$erlang$fennel$fortran$gleam$golang$gradle$haskell$haxe$helm$java$julia$kotlin$lua$maven$mojo$nim$nodejs$ocaml$odin$opa$perl$php$pulumi$purescript$python$quarto$raku$rlang$red$ruby$rust$scala$solidity$swift$terraform$typst$vlang$vagrant$xmake$zig$buf$guix_shell$conda$pixi$meson$spack$memory_usage$aws$gcloud$openstack$azure$direnv$env_var$mise$crystal$custom$sudo$cmd_duration$line_break$jobs$battery$time$status$container$netns$os$shell$character";
        vcs.order = [
          "jj"
          "git"
        ];
        jj_change = {
          # Show only the shortest unique prefix
          change_hash_length = 1;
        };
        custom.jj_desc = {
          description = "First line of the jj description of @";
          when = "jj root --ignore-working-copy";
          shell = [ "sh" ];
          command = ''
            jj log --ignore-working-copy --no-graph --color=never -r @ \
              -T 'truncate_end(50, description.first_line(), "…")'
          '';
          format = "([$output]($style) )";
          style = "italic dimmed";
        };
      };
    };

    fzf = {
      enable = true;
      enableFishIntegration = true;
    };

    zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    eza = {
      enable = true;
      enableFishIntegration = true;
      extraOptions = [
        "--hyperlink"
        "--icons"
        "--group-directories-first"
      ];
    };

    difftastic = {
      enable = true;
      git = {
        enable = true;
        mode = "both";
      };
    };

    bat = {
      enable = true;
      config = {
        style = "grid,header";
      };
    };
  };
}
