{ inputs, ... }:

{
  imports = [
    ../../mod/core
    ../../mod/apps
    ../../mod/shell
    inputs.disko.nixosModules.disko

    ./disks.nix
    ./hardware-configuration.nix
    ./fiio-k11.nix
  ];

  config = {
    apps = {
      _1password.enable = true;
      discord.enable = true;
      firefox.enable = true;
      godot.enable = true;
      helium.enable = true;
      jetbrains.enable = true;
      lutris.enable = true;
      nnd.enable = true;
      ollama.enable = false;
      orcaslicer.enable = true;
      prism.enable = true;
      qmk.enable = true;
      r2modman.enable = true;
      raddebugger.enable = true;
      renderdoc.enable = true;
      slack.enable = true;
      spotify.enable = true;
      tailscale.enable = true;
      vial.enable = true;
      vintagestory.enable = true;
      zed.enable = true;
      zoom.enable = false;
      zoxide.enable = true;
    };
    system.impermanent = true;
    tools = {
      direnv.enable = true;
    };
    user.desktopShell = "dux";
  };
}
