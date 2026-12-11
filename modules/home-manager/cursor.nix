{ pkgs, ... }:
let
  # Variants: ls $(nix build --print-out-paths --no-link nixpkgs#nordzy-cursor-theme)/share/icons
  name = "Nordzy-cursors";
  size = 24;
in
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.nordzy-cursor-theme;
    inherit name size;
    x11.enable = true;
  };

  # Read by GNOME, and by GTK apps in any session
  dconf.settings."org/gnome/desktop/interface" = {
    cursor-theme = name;
    cursor-size = size;
  };

  wayland.windowManager.niri.extraConfig = ''
    cursor {
        xcursor-theme "${name}"
        xcursor-size ${toString size}
    }
  '';
}
