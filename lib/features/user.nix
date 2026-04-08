{ config, lib, ... }:

{
  options.features.user = lib.mkEnableOption "Admin user";

  config = lib.mkIf config.features.user {
    users.users.admin = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      openssh.authorizedKeys.keys = [];
    };
  };
}
