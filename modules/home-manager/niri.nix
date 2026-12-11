{ ... }:
{
  imports = [
    ./niri-run-or-raise.nix
    ./noctalia.nix
  ];

  programs.swaylock.enable = true;

  # Hides the system-wide autostart entry. GNOME starts IBus without it.
  xdg.configFile."autostart/ibus-daemon.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=IBus
    Hidden=true
  '';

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
        ./niri-environment.kdl
        ./niri-input.kdl
        ./niri-noctalia.kdl
      ]
    );
  };
}
