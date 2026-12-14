{ ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
      tput cup $LINES 0 # Move prompt to bottom
    '';
    plugins = [ ];
    shellAbbrs = {
      rebuild = "sudo nixos-rebuild switch --offline";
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
      jN = "jj new";
      jp = "jj prev -e";
      je = "jj edit";
      jc = "jj commit";
      jC = {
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
        body = builtins.readFile ./functions/lll.fish;
        wraps = "ls";
      };
      y = {
        body = builtins.readFile ./functions/y.fish;
        wraps = "yazi";
      };
      clip.body = builtins.readFile ./functions/clip.fish;
      check-all-repos.body = builtins.readFile ./functions/check-all-repos.fish;
    };
  };
}
