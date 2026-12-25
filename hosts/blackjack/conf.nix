{
  lib,
  pkgs,
  ...
}: {
  imports = [
    ../ai.nix
    ../audio.nix
    ../boot.nix
    ../coding.nix
    ../games.nix
    ../i18n.nix
    ../networking.nix
    ../nix.nix
    ../productivity.nix
    ../utils.nix

    ../nnn
  ];

  services.printing.enable = true;

  catppuccin.enable = true;
  catppuccin.autoEnable = true;

  rcat = {
    ai.enable = true;

    coding.lsp = true;

    boot = {
      systemd-boot = true;
      useLatestKernel = true;
    };

    gaming = {
      launchers.steam = true;
      launchers.smm = true;
      launchers.heroic = true;
      hardware.amd = true;

      utils = {
        gamescope = true;
        recorder = true;
      };
    };

    networking.hostName = "blackjack";

    productivity = {
      spotify = true;
      youtube-music = true;
      distrobox = true;
    };
  };

  services.qbittorrent = {
    enable = true;
    openFirewall = true;
  };

  services.envfs.enable = true;

  environment.systemPackages = with pkgs; [
    element-desktop
    qbittorrent
    telegram-desktop
  ];

  networking.firewall.allowedTCPPorts = [7777];
  networking.firewall.allowedUDPPorts = [7777];

  # the version this file was generated with
  system.stateVersion = "25.05";
}
