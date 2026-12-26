{ pkgs, ... }:

{
  imports = [
    ./ly.nix
    ./power.nix
    ./audio.nix
    ./network.nix
    ./polkit-agent.nix
    ./gnome-rfkill.nix
  ];

  security.polkit.enable = true;

  services = {
    dbus.enable = true;
    udisks2.enable = true; # disk and USB drive management
    gvfs.enable = true; # trash, network sharing, and MTP support
    gnome.gnome-keyring.enable = true; # keyring for storing secrets
    gnome.sushi.enable = true; # quick previewer for nautilus
  };

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-gnome3;
  };
}
