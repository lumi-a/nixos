{ pkgs, ... }:
let
  rev = "89118c98d4bf6164450035278f63fd4fc0ecbeac";
  script = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/fasterius/niri-run-or-raise/${rev}/niri-run-or-raise.sh";
    hash = "sha256-QHdkvTcp0uTQXQwolmP+DnBAfMhglPVSQwvHE7/LzGQ=";
  };
in
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "niri-run-or-raise";
      runtimeInputs = [
        pkgs.jq
        pkgs.libnotify
      ];
      text = ''exec ${pkgs.bash}/bin/bash ${script} "$@"'';
    })
  ];
}
