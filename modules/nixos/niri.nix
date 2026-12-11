{ pkgs, ... }:
{
  # https://wiki.nixos.org/wiki/Niri/en
  programs.niri.enable = true;

  # Without a PAM service swaylock can't check your password and stays locked
  security.pam.services.swaylock = { };

  # For Noctalia's screen recorder plugin
  programs.gpu-screen-recorder.enable = true;
  environment.systemPackages = [ pkgs.slurp ];
}
