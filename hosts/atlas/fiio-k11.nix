{ ... }:

{
  # The FiiO K11 (USB id 2972:0077) is an async USB Audio Class 2 DAC.  After
  # suspend/resume, the Fresco Logic xHCI controller it hangs off of
  # (0000:21:00.0) logs "xHC error in resume" and the kernel soft-resets the
  # device without unbinding/re-probing snd-usb-audio.  That leaves the DAC's
  # feedback clock out of sync, so output plays back slowed down / pitch shifted
  # until the DAC is physically unplugged and replugged.
  #
  # This unit runs after the system resumes and forces a full logical
  # re-enumeration (equivalent to unplug/replug) by toggling the device's USB
  # `authorized` sysfs attribute.
  systemd.services.fiio-k11-reset = {
    description = "Re-enumerate FiiO K11 USB DAC after resume";

    # sleep.target becomes active once the system has resumed, so ordering after
    # it runs this unit post-resume (and covers suspend, hibernate, and friends).
    after = [ "sleep.target" ];
    wantedBy = [ "sleep.target" ];

    serviceConfig = {
      Type = "oneshot";
    };

    script = ''
      set -eu

      for dev in /sys/bus/usb/devices/*; do
        [ -r "$dev/idVendor" ] || continue
        [ -r "$dev/idProduct" ] || continue
        [ "$(cat "$dev/idVendor")" = "2972" ] || continue
        [ "$(cat "$dev/idProduct")" = "0077" ] || continue

        echo "fiio-k11-reset: re-enumerating $dev" >&2
        echo 0 > "$dev/authorized"
        sleep 1
        echo 1 > "$dev/authorized"
      done
    '';
  };
}
