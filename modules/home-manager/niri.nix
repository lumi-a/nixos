{ ... }:
{
  imports = [
    ./niri-run-or-raise.nix
    ./noctalia.nix
  ];

  programs.swaylock.enable = true;

  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = false;
    portalPackage = null;

    enableDefaultConfig = true;
    # Overrides Default Config
    extraConfig = builtins.concatStringsSep "\n" (
      map builtins.readFile [
        ./niri-appearance.kdl
        ./niri-binds.kdl
        ./niri-input.kdl
        ./niri-noctalia.kdl
      ]
    );
  };
}
