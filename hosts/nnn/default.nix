{pkgs, ...}: {
  imports = [
    ./noctalia.nix
    ./niri.nix
  ];

  environment.systemPackages = with pkgs; [
    qalculate-gtk

    # kde packages
    kdePackages.kate
    kdePackages.kalk
    kdePackages.kdenlive

    # styling qt
    kdePackages.qtstyleplugin-kvantum
    kdePackages.qt6ct
  ];
}
