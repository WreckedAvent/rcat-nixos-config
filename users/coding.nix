{
  lib,
  config,
  pkgs,
  ...
}: let
  opts = config.rcat.coding;
  inherit (lib) mkIf mkEnableOption;
in {
  options.rcat.coding = {
    helix = mkEnableOption "helix opinionated 'post-modern' editor";
    zed = mkEnableOption "zed ai editor";
    direnv = mkEnableOption "direnv automatic environment switcher";
  };

  config.programs = {
    helix = mkIf opts.helix {
      enable = true;
      defaultEditor = true;
      settings = {
        editor = {
          line-number = "relative";
          end-of-line-diagnostics = "hint";
          rulers = [80 120];

          # this character doesn't show up on macos for ... reasons
          indent-guides = {
            character =
              if pkgs.stdenv.hostPlatform.isLinux
              then "⸽"
              else "╎";
            render = true;
          };

          inline-diagnostics = {
            cursor-line = "error"; # Show inline diagnostics when the cursor is on the line
            other-lines = "disable"; # Don't expand diagnostics unless the cursor is on the line
          };

          lsp = {
            display-messages = true;
            display-inlay-hints = true;
          };
        };
      };

      languages = {
        # nib setup
        language-server.nib = {
          command = "nib";
          args = ["lsp"];
        };

        language = [{
          name = "nix";
          auto-format = true;
          language-servers = ["nib"];
        }];
      };
    };

    zed-editor = mkIf opts.zed {
      enable = true;
    };

    direnv = mkIf opts.direnv {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };
  };
}
