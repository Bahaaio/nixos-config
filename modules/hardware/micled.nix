{ pkgs, ... }:

{
  # allow non-root users to change the mic mute LED brightness
  services.udev.extraRules = ''
    ACTION=="add|change", SUBSYSTEM=="leds", KERNEL=="platform::micmute", MODE="0666", \
    RUN+="${pkgs.coreutils}/bin/chmod 0666 /sys/class/leds/platform::micmute/brightness"
  '';
}
