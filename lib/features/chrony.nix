{ config, lib, ... }:

{
  options.features.networkTime = lib.mkEnableOption "Network time (chrony)";

  config = lib.mkIf config.features.networkTime {
    services.chrony.enable = true;
  };
}
