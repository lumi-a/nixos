{ ... }:
{
  # https://docs.noctalia.dev/noctalia/
  programs.noctalia = {
    enable = true;
    settings = ./noctalia-config.toml;
  };
}
