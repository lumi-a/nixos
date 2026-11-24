{ pkgs, ... }:
let
  providers = [
    "desktopapplications"
    "files" # "/" prefix in walker
    "calc" # "=" prefix
    "symbols" # "." prefix
    "clipboard" # ":" prefix
    "runner" # run arbitrary shell commands
    "providerlist" # switch between the above providers, ";" prefix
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
