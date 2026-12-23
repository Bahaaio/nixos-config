{ inputs, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    config.hyprland.default = [
      "gtk"
      "hyprland"
    ];
  };

  environment.systemPackages = with pkgs; [
    # hypr ecosystem
    hypridle
    hyprlock
    hyprpaper
    hyprsunset
    hyprland-preview-share-picker

    # wayland stuff
    waybar
    wttrbar
    inputs.go-pray.packages.${pkgs.stdenv.hostPlatform.system}.default # waybar prayer times
    wlogout
    wtype
    wl-clipboard
    qt6.qtwayland

    # utils
    copyq
    dunst
    swayosd
    walker
    elephant
    libnotify
    brightnessctl

    # screenshots
    waytator
    tesseract
  ];

  # allow hyprlock to authenticate via PAM
  security.pam.services.hyprlock = {
    # allow hyprlock to unlock gnome-keyring
    enableGnomeKeyring = true;
  };
}
