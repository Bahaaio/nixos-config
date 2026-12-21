{ pkgs, ... }:

{
  # keep the mic-mute LED in sync with the microphone mute state.
  systemd.services.micmute-led-attach = {
    description = "Attach ALSA Capture Switch to the mic-mute LED trigger";
    after = [ "sound.target" ];
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.coreutils ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "micmute-led-attach" ''
        i=0
        until [ -e /sys/class/sound/ctl-led/mic/card0/attach ] || [ "$i" -ge 100 ]; do
          i=$((i + 1))
          sleep 0.1
        done
        echo 'Capture Switch' > /sys/class/sound/ctl-led/mic/card0/attach
      '';
    };
  };
}
