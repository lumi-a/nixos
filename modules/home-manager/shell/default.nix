{ pkgs, ... }:
{
  imports = [
    ./fish.nix
    ./starship.nix
  ];

  home.packages = with pkgs; [
    tldr
    dconf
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
    charm-freeze
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableFishIntegration = true;
      config.global.hide_env_diff = true;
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

    bat = {
      enable = true;
      config = {
        style = "grid,header";
      };
    };
  };
}
