{
  config,
  lib,
  ...
}:
let 
  opts = config.rcat.theme; 
  inherit (lib) mkIf mkEnableOption mkOption types literalExpression;
in
{
  options.rcat.theme = {
    cursor = {
      enable = mkEnableOption "whether or not to set the cursor.";

      package = mkOption {
        description = "Package with the cursors to use.";
        example = literalExpression "pkgs.vanilla-dmz";
        type = types.package;
      };

      name = mkOption {
        description = "Cursor name within the package.";
        example = "Vanilla-DMZ";
        type = types.str; 
      };
      
      size = mkOption {
        description = "Size of the font.";
        example = 64;
        default = 32;
        type = types.int;
      };
    };

    # theme? just catppuccin?
  };

  config = mkIf opts.cursor.enable {
    home.pointerCursor = {
      enable = true;

      gtk.enable = true;
      x11.enable = true;

      inherit (opts.cursor) package name size;
    };
  };
}
