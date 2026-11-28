{ config, lib, ... }:
{
  options.allowedUnfree = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "Names of unfree packages that may be installed. Merges across modules.";
  };

  config = {
    allowedUnfree = [
      "claude-code"
      "celeste"
      "celeste-unwrapped"
    ];

    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) config.allowedUnfree;
  };
}
