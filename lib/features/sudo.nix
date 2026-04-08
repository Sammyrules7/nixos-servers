{ config, lib, ... }:

{
  options.features.sudo = lib.mkEnableOption "Sudo";

  config = lib.mkIf config.features.sudo {
    security.sudo.enable = true;
  };
}
