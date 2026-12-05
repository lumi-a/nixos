{ ... }:
{
  # https://wiki.nixos.org/wiki/Niri/en
  programs.niri.enable = true;

  # Without a PAM service swaylock can't check your password and stays locked
  security.pam.services.swaylock = { };
}
