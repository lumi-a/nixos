{ pkgs, ... }:
{
  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-emoji-blob-bin
      noto-fonts-cjk-sans
      fira-go
      nerd-fonts.iosevka
      nerd-fonts.iosevka-term-slab
      nerd-fonts.symbols-only
      libertinus
    ];
    fontconfig.defaultFonts = {
      serif = [ "FiraGO" ];
      sansSerif = [ "FiraGO" ];
      monospace = [ "Iosevka Nerd Font" ];
    };
  };
}
