{ inputs, pkgs, ... }:

{
  programs = {
    localsend.enable = true;

    nautilus-open-any-terminal = {
      enable = true;
      terminal = "kitty";
    };
  };

  # break reminder for eye strain prevention
  services.safeeyes.enable = true;

  environment.systemPackages = with pkgs; [
    # terminal emulators
    kitty
    wezterm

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
    anomaly-hex
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
