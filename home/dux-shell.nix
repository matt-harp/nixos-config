{
  lib,
  inputs,
  desktopShell,
  ...
}:
{
  imports = [ inputs.dux-shell.homeModules.dank-material-shell ];

  config = lib.mkIf (desktopShell == "dux") {
    programs.dank-material-shell = {
      enable = true;
      systemd = {
        enable = true;
        target = "graphical-session.target";
      };
    };
  };
}
