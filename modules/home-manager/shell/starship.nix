{ ... }:
{
  programs.starship = {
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
}
