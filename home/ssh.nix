{ ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        identityAgent = "~/.1password/agent.sock";
      };

      "footstool" = {
        hostName = "192.168.50.90";
      };

      "pangolin" = {
        hostName = "172.245.226.8";
        port = "9022";
      };
    };
  };

  home.sessionVariables = {
    SSH_AUTH_SOCK = "~/.1password/agent.sock";
  };
}
