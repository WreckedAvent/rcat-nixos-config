{
  inputs,
  ...
}:
{  
  flake.nixosModules.noctalia = {
    pkgs,
    lib,
    config,
    ...
  }: let
    opts = config.rcat.noctalia;
    sys = pkgs.stdenv.hostPlatform.system;
  in {
    options.rcat.noctalia.enable = lib.mkEnableOption "noctalia shell";

    config.environment.systemPackages = lib.mkIf opts.enable [
      inputs.noctalia.packages.${sys}.default
    ];
  };
}
