{
  config,
  inputs,
  lib,
  pkgs,
  username,
  ...
}:
let
  cfg = config.apps.helium;
in
{
  options.apps.helium = {
    enable = lib.mkEnableOption "Helium browser";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.helium
    ];

    user.persist.directories = [
      ".cache/net.imput.helium"
      ".config/net.imput.helium"
    ];

    # WebHID reads and writes raw HID devices through /dev/hidraw*, which is
    # root-only by default. `input` is a standard group on NixOS.
    services.udev.extraRules = ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0660", GROUP="input", TAG+="uaccess"
    '';

    users.users.${username}.extraGroups = [ "input" ];
  };
}
