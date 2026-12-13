{ inputs, ... }:
{
  # System-level part of umbriel: registers the Wayland session so GDM lists it,
  # and sets up the portal. User config lives in modules/home-manager/umbriel.nix.
  imports = [ inputs.umbriel.nixosModules.default ];

  programs.umbriel.enable = true;
}
