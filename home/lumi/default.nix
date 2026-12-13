{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ../../modules/home-manager/shell
    ../../modules/home-manager/git.nix
    ../../modules/home-manager/jj.nix
    ../../modules/home-manager/editor.nix
    ../../modules/home-manager/terminal.nix
    ../../modules/home-manager/gnome.nix
    ../../modules/home-manager/cursor.nix
    ../../modules/home-manager/noctalia.nix
    ../../modules/home-manager/umbriel.nix
    ../../modules/home-manager/signal.nix
    ../../modules/home-manager/elephant.nix
    ../../modules/home-manager/walker.nix
  ];

  home.username = "lumi";
  home.homeDirectory = "/home/lumi";
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    claude-code
    koreader
    librewolf
    pinta
    ungoogled-chromium
    prismlauncher
    wl-clipboard
    (celestegame.override {
      # Download Celeste from itch.io and add it to the nix-store via:
      #   nix-store --add-fixed sha256 celeste-linux.zip
      withEverest = true;
      everest = pkgs.callPackage ../../pkgs/everest/package.nix { };
      writableDir = "/home/lumi/celeste/writable";
      gameDir = "/home/lumi/celeste/game";
    })
    (olympus.override {
      finderHints = "/home/lumi/celeste/game";
    })
  ];

  programs.home-manager.enable = true;
}
