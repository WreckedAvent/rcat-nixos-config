{
  inputs,
  ...
}:
{  
  flake.nixosModules.nib = {
    pkgs,
    lib,
    config,
    ...
  }: let
    opts = config.rcat.nib;
    sys = pkgs.stdenv.hostPlatform.system;
  in {
    options.rcat.nib.enable = lib.mkEnableOption "nib nix lsp";

    config.environment.systemPackages = lib.mkIf opts.enable [
      inputs.nib.packages.${sys}.default
    ];
  };
}
