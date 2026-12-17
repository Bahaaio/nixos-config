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
    hyprpicker

    # wayland stuff
    waybar
    wttrbar
    inputs.go-pray.packages.${pkgs.stdenv.hostPlatform.system}.default # waybar prayer times
    wlogout
    wtype
    wl-clipboard
    swayosd
    qt6.qtwayland

    # utils
    copyq
    dunst
    walker
    elephant
    libnotify
    brightnessctl

    # screenshots
    grim
    slurp
    satty
    tesseract
  ];
}
