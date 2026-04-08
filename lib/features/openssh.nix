{ config, lib, ... }:

{
  options.features.openssh = lib.mkEnableOption "OpenSSH";

  config = lib.mkIf config.features.openssh {
    services.openssh = {
      enable = true;
      settings = {
        PermitRootLogin = "yes";
        PasswordAuthentication = false;
      };
    };
    networking.firewall.allowedTCPPorts = [ 22 ];
  };
}
