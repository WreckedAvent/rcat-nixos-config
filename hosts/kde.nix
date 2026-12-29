{
  pkgs,
  lib,
  ...
}: {
  # x11 is enabled for now
  services.xserver.enable = lib.mkDefault true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.displayManager.sddm = {
    enable = true;
    theme = lib.mkOrder 900 "catppuccin-mocha-mauve";
  };

  services.desktopManager.plasma6.enable = true;

  environment.systemPackages = let
    first-party = with pkgs.kdePackages; [
      kate
      kcalc
      kdenlive
      plasma-systemmonitor
    ];
    third-party = with pkgs; [
      catppuccin-sddm
      plasma-browser-integration
      qtstyleplugin-kvantum
    ];
  in
    first-party ++ third-party;
}
