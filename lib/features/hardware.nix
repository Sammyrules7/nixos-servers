{ config, lib, ... }:

{
  options.features.hardware = lib.mkEnableOption "Hardware support";

  config = lib.mkIf config.features.hardware {
    hardware.enableRedistributFirmware = true;
    hardware.enableAllHardware = true;
  };
}
