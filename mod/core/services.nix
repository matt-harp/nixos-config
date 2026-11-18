{ pkgs, ... }:
{
  services = {
    gvfs.enable = true;
    gnome = {
      tinysparql.enable = true;
      gnome-keyring.enable = true;
    };
    dbus.enable = true;
    fstrim.enable = true;

    # needed for GNOME services outside of GNOME Desktop
    dbus.packages = with pkgs; [
      gcr_3
      gnome-settings-daemon
    ];

    # prevent shutdown when plugged in
    logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
  };
}
