{ config, lib, ... }:

{
  options.features.network = lib.mkEnableOption "Basic network";

  config = lib.mkIf config.features.network {
    networking.firewall.enable = true;
  };
}
