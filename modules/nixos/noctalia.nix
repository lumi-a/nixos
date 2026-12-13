{ pkgs, ... }:
{
  # For Noctalia's screen recorder plugin
  programs.gpu-screen-recorder.enable = true;
  environment.systemPackages = [ pkgs.slurp ];
}
