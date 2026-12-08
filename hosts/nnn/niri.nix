{ config, pkgs, lib, ...}: {
  # requirements
  programs.niri.enable = true;
  services.gnome.gnome-keyring.enable = true; # secret service
  security.pam.services.swaylock = {};

  environment.systemPackages = with pkgs; [
    # application launcher
    fuzzel
    # automatically lock
    swayidle
    # locking mechanism
    swaylock
    # notifications
    mako
    # x11
    xwayland-satellite
  ];

  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };

    cursorTheme = lib.mkIf config.rcat.theme.cursor.enable {
      inherit (config.rcat.theme.cursor) package name;
    };
  };

  # NixOS otherwise injects a stripped PATH via Environment= on the niri.service
  # unit which shadows the imported user-manager PATH. Disabling the default
  # lets niri inherit the full PATH set up by niri-session.
  systemd.user.services.niri.enableDefaultPath = false;
}
