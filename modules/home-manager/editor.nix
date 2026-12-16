{ pkgs, ... }:
{
  programs.zed-editor = {
    enable = true;
    defaultEditor = true;
    mutableUserDebug = false;
    mutableUserTasks = false;
    extensions = [
      "nix"
      "toml"
      "typst"
      "alabaster-official"
      # When editing this list, also edit modules/home-manager/zed/user-settings.nix
    ];

    # You can "auto-generate" this from the current config using:
    #   nix-instantiate --eval -E 'builtins.fromJSON (builtins.readFile /home/lumi/.config/zed/settings.json)' | nixfmt > /etc/nixos/modules/home-manager/zed-user-settings.nix
    #   https://discourse.nixos.org/t/how-to-generate-nix-source-from-json/28633/8
    # Remember to first set the following option to `true` before trying to edit settings in zed
    mutableUserSettings = false;
    userSettings = import ./zed/user-settings.nix { pkgs = pkgs; };

    # You can "auto-generate" this from the current config using:
    #   nix-instantiate --eval -E 'builtins.fromJSON (builtins.readFile /home/lumi/.config/zed/keymap.json)' | nixfmt > /etc/nixos/modules/home-manager/zed-keymap.nix
    #   https://discourse.nixos.org/t/how-to-generate-nix-source-from-json/28633/8
    # Remember to first set the following option to `true` before trying to edit settings in zed
    mutableUserKeymaps = false;
    userKeymaps = import ./zed/keymap.nix;

  };
  xdg.dataFile."zed/extensions/installed/jjdescription".source = pkgs.linkFarm "zed-jjdescription" {
    "extension.toml" = pkgs.writeText "extension.toml" ''
      id = "jjdescription"
      name = "jj description"
      version = "0.0.1"
      schema_version = 1
    '';
    "languages/jjdescription/config.toml" = pkgs.writeText "config.toml" ''
      name = "JJ Description"
      grammar = "diff"
      path_suffixes = ["jjdescription"]
      line_comments = ["JJ: "]
    '';
    "languages/jjdescription/highlights.scm" = pkgs.writeText "highlights.scm" ''
      ((context) @comment.jj
        (#match? @comment.jj "^JJ:"))
    '';
  };
}
