{ pkgs, ... }:
let
  providers = [
    "desktopapplications"
  ];
in
{
  xdg.configFile = builtins.listToAttrs (
    map (provider: {
      name = "elephant/providers/${provider}.so";
      value = {
        source = "${pkgs.elephant}/lib/elephant/providers/${provider}.so";
        force = true;
      };
    }) providers
  );
}
