{ pkgs, ... }:
{
  home.packages = [ pkgs.fuzzel ];

  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = false;
    portalPackage = null;

    enableDefaultConfig = true;
    # Overrides Default Config
    extraConfig = builtins.readFile ./niri-binds.kdl;
  };
}
