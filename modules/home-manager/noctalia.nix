{ ... }:
{
  # https://docs.noctalia.dev/noctalia/
  programs.noctalia = {
    enable = true;
    settings.shell = {
      polkit_agent = true;
      niri_overview_type_to_launch_enabled = true;
      niri_overview_close_on_launch_enabled = true;
      screenshot.directory = "~/Screenshots";
    };
  };
}
