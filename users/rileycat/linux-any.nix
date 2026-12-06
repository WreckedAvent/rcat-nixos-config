{pkgs, ...}: {
  # settings that need a linux native host
  # mostly gui apps that don't behave nicely on wsl
  rcat.terminal.alacritty = true;

  home.packages = with pkgs; [
    easyeffects
    usbimager
  ];
}
