{ pkgs, ... }:

{
  # gnome-control-center reads BluetoothHasAirplaneMode from this service
  systemd.user.services.gsd-rfkill = {
    description = "GNOME RFKill support service";

    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    # only run in hyprland
    unitConfig.ConditionEnvironment = [ "XDG_CURRENT_DESKTOP=Hyprland" ];

    serviceConfig = {
      Type = "dbus";
      BusName = "org.gnome.SettingsDaemon.Rfkill";
      ExecStart = "${pkgs.gnome-settings-daemon}/libexec/gsd-rfkill";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 5;
    };
  };
}
