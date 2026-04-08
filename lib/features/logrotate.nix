{ config, lib, ... }:

{
  options.features.logrotate = lib.mkEnableOption "Logrotate";

  config = lib.mkIf config.features.logrotate {
    services.logrotate.enable = true;
  };
}
