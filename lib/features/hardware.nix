{ config, lib, ... }:

{
  options.features.hardware = lib.mkEnableOption "Hardware support";

  config = lib.mkIf config.features.hardware {
    hardware.enableRedistributableFirmware = true;
    hardware.enableAllHardware = true;
  };
}
