{ config, lib, ... }:

{
  options.features.zram = lib.mkEnableOption "Zram swap";

  config = lib.mkIf config.features.zram {
    zramSwap.enable = true;
  };
}
