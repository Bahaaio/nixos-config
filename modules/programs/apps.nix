{ inputs, pkgs, ... }:

{
  programs = {
    localsend.enable = true;

    nautilus-open-any-terminal = {
      enable = true;
      terminal = "wezterm";
    };
  };

  environment.systemPackages = with pkgs; [
    # terminal emulators
    wezterm
    kitty

    # gnome
    nautilus
    gnome-control-center
    gnome-text-editor
    gnome-calculator

    # office
    papers
    wordcraft
    deckcraft

    # social
    vesktop
    zapfast

    # misc
    ticktick
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
