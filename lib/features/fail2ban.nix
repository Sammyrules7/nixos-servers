{ config, lib, ... }:

{
  options.features.fail2ban = lib.mkEnableOption "Fail2ban";

  config = lib.mkIf config.features.fail2ban {
    security.fail2ban.enable = true;
  };
}
