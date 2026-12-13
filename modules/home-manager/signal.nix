{ pkgs, ... }:
{
  home.packages = [
    # Signal's database key is in the GNOME keyring, but Electron only looks
    # there by itself if it recognizes the desktop, which it doesn't for umbriel.
    (pkgs.symlinkJoin {
      name = "signal-desktop";
      paths = [ pkgs.signal-desktop ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/signal-desktop --add-flags --password-store=gnome-libsecret
      '';
    })
  ];
}
