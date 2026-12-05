{ ... }:
{
  imports = [ ./niri-run-or-raise.nix ];

  programs.swaylock.enable = true;

  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = false;
    portalPackage = null;

    enableDefaultConfig = true;
    # Overrides Default Config
    extraConfig = builtins.readFile ./niri-binds.kdl + "\n" + builtins.readFile ./niri-input.kdl;
  };
}
