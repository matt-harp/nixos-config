{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.apps.vial;
in
{
  options.apps.vial = {
    enable = lib.mkEnableOption "Vial";
  };

  config = lib.mkIf cfg.enable {
    user.persist.directories = [ ".cache/Vial" ];

    environment.systemPackages = with pkgs; [
      vial
    ];

    services.udev.packages = [ pkgs.vial ];
  };
}
